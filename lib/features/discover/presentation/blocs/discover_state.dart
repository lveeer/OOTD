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

/// 话题详情加载状态
class DiscoverTopicDetailLoading extends DiscoverState {
  final int topicId;

  const DiscoverTopicDetailLoading({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

/// 话题详情加载成功
class DiscoverTopicDetailLoaded extends DiscoverState {
  final TopicEntity topic;
  final List<PostEntity> posts;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final int currentPage;

  const DiscoverTopicDetailLoaded({
    required this.topic,
    this.posts = const [],
    this.isLoadingMore = false,
    this.hasReachedMax = false,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [topic, posts, isLoadingMore, hasReachedMax, currentPage];

  DiscoverTopicDetailLoaded copyWith({
    TopicEntity? topic,
    List<PostEntity>? posts,
    bool? isLoadingMore,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return DiscoverTopicDetailLoaded(
      topic: topic ?? this.topic,
      posts: posts ?? this.posts,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

/// 话题详情加载失败
class DiscoverTopicDetailError extends DiscoverState {
  final String message;
  final int topicId;

  const DiscoverTopicDetailError({
    required this.message,
    required this.topicId,
  });

  @override
  List<Object?> get props => [message, topicId];
}
