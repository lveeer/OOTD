part of 'draft_list_bloc.dart';

abstract class DraftListState extends Equatable {
  const DraftListState();

  @override
  List<Object?> get props => [];
}

class DraftListInitial extends DraftListState {
  const DraftListInitial();
}

class DraftListLoading extends DraftListState {
  const DraftListLoading();
}

class DraftListLoaded extends DraftListState {
  final List<Draft> drafts;
  final int page;
  final bool hasReachedMax;

  const DraftListLoaded({
    this.drafts = const [],
    this.page = 1,
    this.hasReachedMax = false,
  });

  @override
  List<Object?> get props => [drafts, page, hasReachedMax];

  DraftListLoaded copyWith({
    List<Draft>? drafts,
    int? page,
    bool? hasReachedMax,
  }) {
    return DraftListLoaded(
      drafts: drafts ?? this.drafts,
      page: page ?? this.page,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

class DraftListError extends DraftListState {
  final String message;

  const DraftListError(this.message);

  @override
  List<Object?> get props => [message];
}
