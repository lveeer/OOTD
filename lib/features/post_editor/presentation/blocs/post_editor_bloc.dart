import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../shared/models/media_file.dart';
import '../../../../shared/models/tag.dart';
import '../../domain/repositories/post_editor_repository.dart';

part 'post_editor_event.dart';
part 'post_editor_state.dart';

@injectable
class PostEditorBloc extends Bloc<PostEditorEvent, PostEditorState> {
  final PostEditorRepository repository;

  PostEditorBloc(this.repository) : super(const PostEditorLoaded()) {
    on<AddImages>(_onAddImages);
    on<RemoveImage>(_onRemoveImage);
    on<AddTag>(_onAddTag);
    on<RemoveTag>(_onRemoveTag);
    on<UpdateTag>(_onUpdateTag);
    on<SelectTag>(_onSelectTag);
    on<UpdateContent>(_onUpdateContent);
    on<UpdateTopics>(_onUpdateTopics);
    on<SaveDraft>(_onSaveDraft);
    on<PublishPost>(_onPublishPost);
    on<ClearError>(_onClearError);
    on<LoadDraftToEditor>(_onLoadDraftToEditor);
    on<ResetEditor>(_onResetEditor);
  }

  Future<void> _onAddImages(
    AddImages event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      final newImages = [...currentState.images, ...event.images];

      if (newImages.length > 9) {
        emit(currentState.copyWith(
          error: '最多只能选择9张图片',
        ));
        return;
      }

      emit(currentState.copyWith(images: newImages));
    }
  }

  Future<void> _onRemoveImage(
    RemoveImage event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      final newImages = List<MediaFile>.from(currentState.images);
      newImages.removeAt(event.index);

      final newTags = currentState.tags
          .where((tag) => tag.imageIndex != event.index)
          .map((tag) => tag.imageIndex > event.index
              ? tag.copyWith(imageIndex: tag.imageIndex - 1)
              : tag)
          .toList();

      emit(currentState.copyWith(
        images: newImages,
        tags: newTags,
      ));
    }
  }

  Future<void> _onAddTag(
    AddTag event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      final newTags = [...currentState.tags, event.tag];
      emit(currentState.copyWith(tags: newTags));
    }
  }

  Future<void> _onRemoveTag(
    RemoveTag event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      final newTags = List<Tag>.from(currentState.tags);
      newTags.removeWhere((tag) => tag.id == event.tagId);
      emit(currentState.copyWith(
        tags: newTags,
        selectedTagId: currentState.selectedTagId == event.tagId
            ? null
            : currentState.selectedTagId,
      ));
    }
  }

  Future<void> _onUpdateTag(
    UpdateTag event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      final newTags = currentState.tags.map((tag) {
        return tag.id == event.tag.id ? event.tag : tag;
      }).toList();
      emit(currentState.copyWith(tags: newTags));
    }
  }

  Future<void> _onSelectTag(
    SelectTag event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      emit(currentState.copyWith(selectedTagId: event.tagId));
    }
  }

  Future<void> _onUpdateContent(
    UpdateContent event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      emit(currentState.copyWith(content: event.content));
    }
  }

  Future<void> _onUpdateTopics(
    UpdateTopics event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      emit(currentState.copyWith(topics: event.topics));
    }
  }

  Future<void> _onClearError(
    ClearError event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is PostEditorLoaded) {
      final currentState = state as PostEditorLoaded;
      emit(currentState.copyWith(error: null));
    }
  }

  Future<void> _onSaveDraft(
    SaveDraft event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is! PostEditorLoaded) return;

    final currentState = state as PostEditorLoaded;
    emit(currentState.copyWith(isSaving: true));

    final result = await repository.saveDraft(
      content: currentState.content,
      images: currentState.images,
      tags: currentState.tags,
      topics: currentState.topics,
      location: currentState.location,
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isSaving: false,
        error: _mapFailureToMessage(failure),
      )),
      (_) => emit(currentState.copyWith(
        isSaving: false,
        draftSaved: true,
      )),
    );
  }

  Future<void> _onPublishPost(
    PublishPost event,
    Emitter<PostEditorState> emit,
  ) async {
    if (state is! PostEditorLoaded) return;

    final currentState = state as PostEditorLoaded;

    if (currentState.images.isEmpty) {
      emit(currentState.copyWith(
        error: '请至少选择一张图片',
      ));
      return;
    }

    if (currentState.content.trim().isEmpty) {
      emit(currentState.copyWith(
        error: '请输入帖子内容',
      ));
      return;
    }

    emit(currentState.copyWith(isPublishing: true));

    final result = await repository.createPost(
      content: currentState.content,
      images: currentState.images,
      tags: currentState.tags,
      topics: currentState.topics,
      location: currentState.location,
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isPublishing: false,
        error: _mapFailureToMessage(failure),
      )),
      (data) => emit(currentState.copyWith(
        isPublishing: false,
        draftSaved: false,
        published: true,
        publishedPostId: data['postId'] as String,
      )),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      case NetworkFailure:
        return (failure as NetworkFailure).message;
      case UnauthorizedFailure:
        return (failure as UnauthorizedFailure).message;
      case ValidationFailure:
        return (failure as ValidationFailure).message;
      case UnknownFailure:
        return (failure as UnknownFailure).message;
      case ForbiddenFailure:
        return (failure as ForbiddenFailure).message;
      case NotFoundFailure:
        return (failure as NotFoundFailure).message;
      case TooManyRequestsFailure:
        return (failure as TooManyRequestsFailure).message;
      case CacheFailure:
        return (failure as CacheFailure).message;
      case PermissionDeniedFailure:
        return (failure as PermissionDeniedFailure).message;
      default:
        return failure.message.isNotEmpty ? failure.message : '未知错误';
    }
  }

  Future<void> _onLoadDraftToEditor(
    LoadDraftToEditor event,
    Emitter<PostEditorState> emit,
  ) async {
    emit(const PostEditorLoaded(isLoadingDraft: true));

    final result = await repository.getDraft(event.draftId);

    result.fold(
      (failure) => emit(PostEditorLoaded(
        error: _mapFailureToMessage(failure),
      )),
      (draft) {
        // 将草稿图片 URL 转换为 MediaFile
        final images = draft.images.map((url) {
          return MediaFile(
            id: '',
            path: '',
            url: url,
            type: MediaType.image,
            width: 1,
            height: 1,
            size: 0,
          );
        }).toList();

        emit(PostEditorLoaded(
          images: images,
          content: draft.content ?? '',
          topics: draft.topics,
          location: draft.location,
          currentDraftId: draft.id,
        ));
      },
    );
  }

  void _onResetEditor(
    ResetEditor event,
    Emitter<PostEditorState> emit,
  ) {
    emit(const PostEditorLoaded());
  }
}
