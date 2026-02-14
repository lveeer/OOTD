part of 'draft_list_bloc.dart';

abstract class DraftListEvent extends Equatable {
  const DraftListEvent();

  @override
  List<Object?> get props => [];
}

/// 加载草稿列表
class LoadDrafts extends DraftListEvent {
  final int size;
  final bool isRefresh;

  const LoadDrafts({this.size = 20, this.isRefresh = false});

  @override
  List<Object?> get props => [size, isRefresh];
}

/// 刷新草稿列表
class RefreshDrafts extends DraftListEvent {
  const RefreshDrafts();
}

/// 删除草稿
class DeleteDraft extends DraftListEvent {
  final String draftId;

  const DeleteDraft(this.draftId);

  @override
  List<Object?> get props => [draftId];
}
