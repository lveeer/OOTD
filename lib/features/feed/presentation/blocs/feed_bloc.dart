import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/get_feed_usecase.dart';
import '../../domain/repositories/feed_repository.dart';

part 'feed_event.dart';
part 'feed_state.dart';

@injectable
class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final GetFeedUseCase getFeedUseCase;
  final FeedRepository feedRepository;

  int _currentPage = 1;
  static const int _pageSize = 20;
  bool _hasMore = true;
  String _currentCategory = 'recommend';

  FeedBloc({
    required this.getFeedUseCase,
    required this.feedRepository,
  }) : super(FeedInitial()) {
    on<FeedFetchRequested>(_onFeedFetchRequested);
    on<FeedRefreshRequested>(_onFeedRefreshRequested);
    on<FeedLoadMoreRequested>(_onFeedLoadMoreRequested);
    on<FeedLikeToggled>(_onFeedLikeToggled);
    on<FeedCategoryChanged>(_onFeedCategoryChanged);
  }

  Future<void> _onFeedFetchRequested(
    FeedFetchRequested event,
    Emitter<FeedState> emit,
  ) async {
    emit(FeedLoading(category: _currentCategory));

    final result = await _fetchPostsByCategory(
      category: _currentCategory,
      page: 1,
      size: _pageSize,
    );

    result.fold(
      (failure) => emit(FeedError(
        message: _mapFailureToMessage(failure),
        category: _currentCategory,
      )),
      (posts) {
        _currentPage = 1;
        _hasMore = posts.length >= _pageSize;
        emit(FeedLoaded(
          posts: posts,
          hasMore: _hasMore,
          category: _currentCategory,
        ));
      },
    );
  }

  Future<void> _onFeedRefreshRequested(
    FeedRefreshRequested event,
    Emitter<FeedState> emit,
  ) async {
    List<PostEntity> currentPosts = [];
    if (state is FeedLoaded) {
      currentPosts = (state as FeedLoaded).posts;
    } else if (state is FeedRefreshing) {
      currentPosts = (state as FeedRefreshing).posts;
    }

    emit(FeedRefreshing(
      posts: currentPosts,
      category: _currentCategory,
    ));

    final result = await _fetchPostsByCategory(
      category: _currentCategory,
      page: 1,
      size: _pageSize,
    );

    result.fold(
      (failure) => emit(FeedError(
        message: _mapFailureToMessage(failure),
        category: _currentCategory,
      )),
      (posts) {
        _currentPage = 1;
        _hasMore = posts.length >= _pageSize;
        emit(FeedLoaded(
          posts: posts,
          hasMore: _hasMore,
          category: _currentCategory,
        ));
      },
    );
  }

  Future<void> _onFeedLoadMoreRequested(
    FeedLoadMoreRequested event,
    Emitter<FeedState> emit,
  ) async {
    if (state is! FeedLoaded) return;

    final currentState = state as FeedLoaded;
    if (currentState.isLoadingMore || !_hasMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final result = await _fetchPostsByCategory(
      category: _currentCategory,
      page: _currentPage + 1,
      size: _pageSize,
    );

    result.fold(
      (failure) => emit(currentState.copyWith(isLoadingMore: false)),
      (posts) {
        _currentPage++;
        _hasMore = posts.length >= _pageSize;
        emit(currentState.copyWith(
          posts: [...currentState.posts, ...posts],
          isLoadingMore: false,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onFeedLikeToggled(
    FeedLikeToggled event,
    Emitter<FeedState> emit,
  ) async {
    if (state is! FeedLoaded) return;

    final currentState = state as FeedLoaded;
    final updatedPosts = currentState.posts.map((post) {
      if (post.id == event.postId) {
        return post.copyWith(
          isLiked: !post.isLiked,
          likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
        );
      }
      return post;
    }).toList();

    emit(currentState.copyWith(posts: updatedPosts));
  }

  Future<void> _onFeedCategoryChanged(
    FeedCategoryChanged event,
    Emitter<FeedState> emit,
  ) async {
    _currentCategory = event.category;
    _currentPage = 1;
    _hasMore = true;

    emit(FeedLoading(category: _currentCategory));

    final result = await _fetchPostsByCategory(
      category: _currentCategory,
      page: 1,
      size: _pageSize,
    );

    result.fold(
      (failure) => emit(FeedError(
        message: _mapFailureToMessage(failure),
        category: _currentCategory,
      )),
      (posts) {
        _hasMore = posts.length >= _pageSize;
        emit(FeedLoaded(
          posts: posts,
          hasMore: _hasMore,
          category: _currentCategory,
        ));
      },
    );
  }

  Future<Either<Failure, List<PostEntity>>> _fetchPostsByCategory({
    required String category,
    required int page,
    required int size,
  }) {
    switch (category) {
      case 'recommend':
        return feedRepository.getRecommendFeed(page: page, size: size);
      case 'following':
        return feedRepository.getFeed(page: page, size: size);
      case 'hot':
        // 暂时使用推荐流作为热门流，后续可以添加专门的接口
        return feedRepository.getRecommendFeed(page: page, size: size);
      default:
        return feedRepository.getRecommendFeed(page: page, size: size);
    }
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
      case NotImplementedFailure:
        return (failure as NotImplementedFailure).message;
      default:
        return failure.message.isNotEmpty ? failure.message : '未知错误';
    }
  }
}
