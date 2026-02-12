part of 'feed_bloc.dart';

abstract class FeedState extends Equatable {
  final String category;

  const FeedState({this.category = 'recommend'});

  @override
  List<Object?> get props => [category];
}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {
  const FeedLoading({super.category = 'recommend'});
}

class FeedRefreshing extends FeedState {
  final List<PostEntity> posts;

  const FeedRefreshing({
    this.posts = const [],
    super.category = 'recommend',
  });

  @override
  List<Object?> get props => [posts, category];
}

class FeedLoaded extends FeedState {
  final List<PostEntity> posts;
  final bool hasMore;
  final bool isLoadingMore;

  const FeedLoaded({
    this.posts = const [],
    this.hasMore = true,
    this.isLoadingMore = false,
    super.category = 'recommend',
  });

  @override
  List<Object?> get props => [posts, hasMore, isLoadingMore, category];

  FeedLoaded copyWith({
    List<PostEntity>? posts,
    bool? hasMore,
    bool? isLoadingMore,
    String? category,
  }) {
    return FeedLoaded(
      posts: posts ?? this.posts,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      category: category ?? this.category,
    );
  }
}

class FeedError extends FeedState {
  final String message;

  const FeedError({
    required this.message,
    super.category = 'recommend',
  });

  @override
  List<Object?> get props => [message, category];
}
