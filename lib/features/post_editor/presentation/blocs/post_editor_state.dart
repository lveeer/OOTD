part of 'post_editor_bloc.dart';

abstract class PostEditorState extends Equatable {
  const PostEditorState();

  @override
  List<Object?> get props => [];
}

class PostEditorInitial extends PostEditorState {}

class PostEditorLoaded extends PostEditorState {
  final List<MediaFile> images;
  final List<Tag> tags;
  final String content;
  final List<String> topics;
  final String? location;
  final String? selectedTagId;
  final bool isSaving;
  final bool isPublishing;
  final bool draftSaved;
  final bool published;
  final String? publishedPostId;
  final String? error;
  final String? currentDraftId;
  final bool isLoadingDraft;

  const PostEditorLoaded({
    this.images = const [],
    this.tags = const [],
    this.content = '',
    this.topics = const [],
    this.location,
    this.selectedTagId,
    this.isSaving = false,
    this.isPublishing = false,
    this.draftSaved = false,
    this.published = false,
    this.publishedPostId,
    this.error,
    this.currentDraftId,
    this.isLoadingDraft = false,
  });

  Tag? get selectedTag {
    if (selectedTagId == null) return null;
    try {
      return tags.firstWhere((tag) => tag.id == selectedTagId);
    } catch (e) {
      return null;
    }
  }

  @override
  List<Object?> get props => [
        images,
        tags,
        content,
        topics,
        location,
        selectedTagId,
        isSaving,
        isPublishing,
        draftSaved,
        published,
        publishedPostId,
        error,
        currentDraftId,
        isLoadingDraft,
      ];

  PostEditorLoaded copyWith({
    List<MediaFile>? images,
    List<Tag>? tags,
    String? content,
    List<String>? topics,
    String? location,
    String? selectedTagId,
    bool? isSaving,
    bool? isPublishing,
    bool? draftSaved,
    bool? published,
    String? publishedPostId,
    String? error,
    String? currentDraftId,
    bool? isLoadingDraft,
  }) {
    return PostEditorLoaded(
      images: images ?? this.images,
      tags: tags ?? this.tags,
      content: content ?? this.content,
      topics: topics ?? this.topics,
      location: location ?? this.location,
      selectedTagId: selectedTagId,
      isSaving: isSaving ?? this.isSaving,
      isPublishing: isPublishing ?? this.isPublishing,
      draftSaved: draftSaved ?? this.draftSaved,
      published: published ?? this.published,
      publishedPostId: publishedPostId ?? this.publishedPostId,
      error: error,
      currentDraftId: currentDraftId ?? this.currentDraftId,
      isLoadingDraft: isLoadingDraft ?? this.isLoadingDraft,
    );
  }
}

class PostEditorPublished extends PostEditorState {}
