import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/models/draft_models.dart';
import '../../domain/repositories/post_editor_repository.dart';

part 'draft_list_event.dart';
part 'draft_list_state.dart';

@injectable
class DraftListBloc extends Bloc<DraftListEvent, DraftListState> {
  final PostEditorRepository repository;

  DraftListBloc(this.repository) : super(const DraftListInitial()) {
    on<LoadDrafts>(_onLoadDrafts);
    on<DeleteDraft>(_onDeleteDraft);
    on<RefreshDrafts>(_onRefreshDrafts);
  }

  Future<void> _onLoadDrafts(
    LoadDrafts event,
    Emitter<DraftListState> emit,
  ) async {
    if (state is DraftListLoaded && (state as DraftListLoaded).hasReachedMax) {
      return;
    }

    final currentState = state;
    int page = 1;

    if (currentState is DraftListLoaded && !event.isRefresh) {
      page = currentState.page + 1;
    }

    if (event.isRefresh) {
      emit(const DraftListLoading());
    }

    final result = await repository.getDrafts(page: page, size: event.size);

    result.fold(
      (failure) => emit(DraftListError(failure.message)),
      (drafts) {
        if (currentState is DraftListLoaded && !event.isRefresh) {
          final newDrafts = [...currentState.drafts, ...drafts];
          emit(currentState.copyWith(
            drafts: newDrafts,
            page: page,
            hasReachedMax: drafts.length < event.size,
          ));
        } else {
          emit(DraftListLoaded(
            drafts: drafts,
            page: page,
            hasReachedMax: drafts.length < event.size,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshDrafts(
    RefreshDrafts event,
    Emitter<DraftListState> emit,
  ) async {
    add(const LoadDrafts(isRefresh: true));
  }

  Future<void> _onDeleteDraft(
    DeleteDraft event,
    Emitter<DraftListState> emit,
  ) async {
    if (state is! DraftListLoaded) return;

    final currentState = state as DraftListLoaded;
    final originalDrafts = List<Draft>.from(currentState.drafts);

    // 先乐观更新 UI
    emit(currentState.copyWith(
      drafts: originalDrafts.where((d) => d.id != event.draftId).toList(),
    ));

    final result = await repository.deleteDraft(event.draftId);

    result.fold(
      (failure) {
        // 恢复原始数据
        emit(currentState.copyWith(drafts: originalDrafts));
        emit(DraftListError(failure.message));
      },
      (_) {
        // 删除成功，不需要额外操作
      },
    );
  }
}
