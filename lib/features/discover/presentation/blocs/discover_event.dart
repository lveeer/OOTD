part of 'discover_bloc.dart';

abstract class DiscoverEvent extends Equatable {
  const DiscoverEvent();

  @override
  List<Object?> get props => [];
}

class DiscoverFetchRequested extends DiscoverEvent {}

class DiscoverRefreshRequested extends DiscoverEvent {}

class DiscoverSearchRequested extends DiscoverEvent {
  final String query;

  const DiscoverSearchRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

class DiscoverTopicToggled extends DiscoverEvent {
  final String topicId;

  const DiscoverTopicToggled({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

class DiscoverUserFollowToggled extends DiscoverEvent {
  final String userId;

  const DiscoverUserFollowToggled({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class DiscoverTopicsFetchRequested extends DiscoverEvent {
  final int page;
  final int size;

  const DiscoverTopicsFetchRequested({
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [page, size];
}

class DiscoverTopicDetailFetchRequested extends DiscoverEvent {
  final int topicId;

  const DiscoverTopicDetailFetchRequested({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

class DiscoverTopicsSearchRequested extends DiscoverEvent {
  final String keyword;
  final int page;
  final int size;

  const DiscoverTopicsSearchRequested({
    required this.keyword,
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [keyword, page, size];
}

class DiscoverTopicFollowToggled extends DiscoverEvent {
  final int topicId;

  const DiscoverTopicFollowToggled({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

class DiscoverTopicPostsFetchRequested extends DiscoverEvent {
  final int topicId;
  final int page;
  final int size;
  final String? sortBy;

  const DiscoverTopicPostsFetchRequested({
    required this.topicId,
    this.page = 1,
    this.size = 20,
    this.sortBy,
  });

  @override
  List<Object?> get props => [topicId, page, size, sortBy];
}
