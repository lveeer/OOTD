part of 'discover_bloc.dart';

abstract class DiscoverState extends Equatable {
  const DiscoverState();

  @override
  List<Object?> get props => [];
}

class DiscoverInitial extends DiscoverState {}

class DiscoverLoading extends DiscoverState {}

class DiscoverRefreshing extends DiscoverState {
  final List<TopicEntity> topics;
  final List<UserEntity> recommendedUsers;
  final List<PostEntity> trendingPosts;
  final Set<String> followedTopics;

  const DiscoverRefreshing({
    this.topics = const [],
    this.recommendedUsers = const [],
    this.trendingPosts = const [],
    this.followedTopics = const {},
  });

  @override
  List<Object?> get props =>
      [topics, recommendedUsers, trendingPosts, followedTopics];
}

class DiscoverLoaded extends DiscoverState {
  final List<TopicEntity> topics;
  final List<UserEntity> recommendedUsers;
  final List<PostEntity> trendingPosts;
  final Set<String> followedTopics;

  const DiscoverLoaded({
    this.topics = const [],
    this.recommendedUsers = const [],
    this.trendingPosts = const [],
    this.followedTopics = const {},
  });

  @override
  List<Object?> get props =>
      [topics, recommendedUsers, trendingPosts, followedTopics];

  DiscoverLoaded copyWith({
    List<TopicEntity>? topics,
    List<UserEntity>? recommendedUsers,
    List<PostEntity>? trendingPosts,
    Set<String>? followedTopics,
  }) {
    return DiscoverLoaded(
      topics: topics ?? this.topics,
      recommendedUsers: recommendedUsers ?? this.recommendedUsers,
      trendingPosts: trendingPosts ?? this.trendingPosts,
      followedTopics: followedTopics ?? this.followedTopics,
    );
  }
}

class DiscoverError extends DiscoverState {
  final String message;

  const DiscoverError({required this.message});

  @override
  List<Object?> get props => [message];
}
