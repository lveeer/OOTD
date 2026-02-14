import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/topic_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/discover_repository.dart';
import '../../domain/usecases/get_topics.dart';
import '../../domain/usecases/get_topic_detail.dart';
import '../../domain/usecases/search_topics.dart';
import '../../domain/usecases/follow_topic.dart';
import '../../domain/usecases/unfollow_topic.dart';

part 'discover_event.dart';
part 'discover_state.dart';

@injectable
class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  final DiscoverRepository repository;
  final GetTopics getTopics;
  final GetTopicDetail getTopicDetail;
  final SearchTopics searchTopics;
  final FollowTopic followTopic;
  final UnfollowTopic unfollowTopic;

  DiscoverBloc(
    this.repository,
    this.getTopics,
    this.getTopicDetail,
    this.searchTopics,
    this.followTopic,
    this.unfollowTopic,
  ) : super(DiscoverInitial()) {
    on<DiscoverFetchRequested>(_onDiscoverFetchRequested);
    on<DiscoverRefreshRequested>(_onDiscoverRefreshRequested);
    on<DiscoverSearchRequested>(_onDiscoverSearchRequested);
    on<DiscoverTopicToggled>(_onDiscoverTopicToggled);
    on<DiscoverUserFollowToggled>(_onDiscoverUserFollowToggled);
    on<DiscoverTopicsFetchRequested>(_onDiscoverTopicsFetchRequested);
    on<DiscoverTopicDetailFetchRequested>(_onDiscoverTopicDetailFetchRequested);
    on<DiscoverTopicsSearchRequested>(_onDiscoverTopicsSearchRequested);
    on<DiscoverTopicFollowToggled>(_onDiscoverTopicFollowToggled);
    on<DiscoverTopicPostsFetchRequested>(_onDiscoverTopicPostsFetchRequested);
  }

  Future<void> _onDiscoverFetchRequested(
    DiscoverFetchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    emit(DiscoverLoading());

    final results = await Future.wait([
      repository.getHotTopics(limit: 10),
      repository.getRecommendedUsers(),
      repository.getTrendingPosts(),
    ]);

    final topicsResult = results[0] as Either<Failure, List<TopicEntity>>;
    final usersResult = results[1] as Either<Failure, List<UserEntity>>;
    final postsResult = results[2] as Either<Failure, List<PostEntity>>;

    topicsResult.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (topics) {
        usersResult.fold(
          (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
          (users) {
            postsResult.fold(
              (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
              (posts) {
                emit(DiscoverLoaded(
                  topics: topics,
                  recommendedUsers: users,
                  trendingPosts: posts,
                  followedTopics: const {},
                ));
              },
            );
          },
        );
      },
    );
  }

  Future<void> _onDiscoverRefreshRequested(
    DiscoverRefreshRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    if (state is! DiscoverLoaded) return;

    final currentState = state as DiscoverLoaded;
    emit(DiscoverRefreshing(
      topics: currentState.topics,
      recommendedUsers: currentState.recommendedUsers,
      trendingPosts: currentState.trendingPosts,
      followedTopics: currentState.followedTopics,
    ));

    final results = await Future.wait([
      repository.getHotTopics(limit: 10),
      repository.getRecommendedUsers(),
      repository.getTrendingPosts(),
    ]);

    final topicsResult = results[0] as Either<Failure, List<TopicEntity>>;
    final usersResult = results[1] as Either<Failure, List<UserEntity>>;
    final postsResult = results[2] as Either<Failure, List<PostEntity>>;

    topicsResult.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (topics) {
        usersResult.fold(
          (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
          (users) {
            postsResult.fold(
              (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
              (posts) {
                emit(currentState.copyWith(
                  topics: topics,
                  recommendedUsers: users,
                  trendingPosts: posts,
                ));
              },
            );
          },
        );
      },
    );
  }

  Future<void> _onDiscoverSearchRequested(
    DiscoverSearchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    // TODO: 实现搜索功能
    // 目前仅作为占位，实际应该跳转到搜索结果页面
  }

  Future<void> _onDiscoverTopicToggled(
    DiscoverTopicToggled event,
    Emitter<DiscoverState> emit,
  ) async {
    if (state is! DiscoverLoaded) return;

    final currentState = state as DiscoverLoaded;
    final updatedFollowedTopics = Set<String>.from(currentState.followedTopics);

    if (updatedFollowedTopics.contains(event.topicId)) {
      updatedFollowedTopics.remove(event.topicId);
    } else {
      updatedFollowedTopics.add(event.topicId);
    }

    emit(currentState.copyWith(followedTopics: updatedFollowedTopics));
  }

  Future<void> _onDiscoverUserFollowToggled(
    DiscoverUserFollowToggled event,
    Emitter<DiscoverState> emit,
  ) async {
    if (state is! DiscoverLoaded) return;

    final currentState = state as DiscoverLoaded;
    final userIndex = currentState.recommendedUsers.indexWhere((u) => u.id == event.userId);

    if (userIndex == -1) return;

    final user = currentState.recommendedUsers[userIndex];

    final result = user.isFollowing
        ? await repository.unfollowUser(user.id)
        : await repository.followUser(user.id);

    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (_) {
        final updatedUsers = List<UserEntity>.from(currentState.recommendedUsers);
        updatedUsers[userIndex] = user.copyWith(
          isFollowing: !user.isFollowing,
          followersCount: user.isFollowing
              ? user.followersCount - 1
              : user.followersCount + 1,
        );
        emit(currentState.copyWith(recommendedUsers: updatedUsers));
      },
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

  Future<void> _onDiscoverTopicsFetchRequested(
    DiscoverTopicsFetchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    final result = await getTopics(
      GetTopicsParams(page: event.page, size: event.size),
    );
    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (topics) {
        if (state is DiscoverLoaded) {
          emit((state as DiscoverLoaded).copyWith(topics: topics));
        } else {
          emit(DiscoverLoaded(
            topics: topics,
            recommendedUsers: const [],
            trendingPosts: const [],
            followedTopics: const {},
          ));
        }
      },
    );
  }

  Future<void> _onDiscoverTopicDetailFetchRequested(
    DiscoverTopicDetailFetchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    final result = await getTopicDetail(
      GetTopicDetailParams(topicId: event.topicId),
    );
    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (topic) {
        // 更新话题列表中的对应话题
        if (state is DiscoverLoaded) {
          final currentState = state as DiscoverLoaded;
          final updatedTopics = currentState.topics.map((t) {
            return t.id == topic.id.toString() ? topic : t;
          }).toList();
          emit(currentState.copyWith(topics: updatedTopics));
        }
      },
    );
  }

  Future<void> _onDiscoverTopicsSearchRequested(
    DiscoverTopicsSearchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    final result = await searchTopics(
      SearchTopicsParams(
        keyword: event.keyword,
        page: event.page,
        size: event.size,
      ),
    );
    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (topics) {
        if (state is DiscoverLoaded) {
          emit((state as DiscoverLoaded).copyWith(topics: topics));
        } else {
          emit(DiscoverLoaded(
            topics: topics,
            recommendedUsers: const [],
            trendingPosts: const [],
            followedTopics: const {},
          ));
        }
      },
    );
  }

  Future<void> _onDiscoverTopicFollowToggled(
    DiscoverTopicFollowToggled event,
    Emitter<DiscoverState> emit,
  ) async {
    if (state is! DiscoverLoaded) return;

    final currentState = state as DiscoverLoaded;
    final updatedFollowedTopics = Set<String>.from(currentState.followedTopics);
    final topicIdStr = event.topicId.toString();
    final isFollowing = updatedFollowedTopics.contains(topicIdStr);

    final result = isFollowing
        ? await unfollowTopic(UnfollowTopicParams(topicId: event.topicId))
        : await followTopic(FollowTopicParams(topicId: event.topicId));

    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (_) {
        if (isFollowing) {
          updatedFollowedTopics.remove(topicIdStr);
        } else {
          updatedFollowedTopics.add(topicIdStr);
        }
        emit(currentState.copyWith(followedTopics: updatedFollowedTopics));
      },
    );
  }

  Future<void> _onDiscoverTopicPostsFetchRequested(
    DiscoverTopicPostsFetchRequested event,
    Emitter<DiscoverState> emit,
  ) async {
    // 首次加载时显示加载状态
    if (event.page == 1) {
      emit(DiscoverTopicDetailLoading(topicId: event.topicId));
    }

    // 并行获取话题详情和帖子列表
    final results = await Future.wait([
      getTopicDetail(GetTopicDetailParams(topicId: event.topicId)),
      repository.getTopicPosts(
        topicId: event.topicId,
        page: event.page,
        size: event.size,
        sortBy: event.sortBy,
      ),
    ]);

    final topicResult = results[0] as Either<Failure, TopicEntity>;
    final postsResult = results[1] as Either<Failure, List<PostEntity>>;

    topicResult.fold(
      (failure) => emit(DiscoverTopicDetailError(
        message: _mapFailureToMessage(failure),
        topicId: event.topicId,
      )),
      (topic) {
        postsResult.fold(
          (failure) => emit(DiscoverTopicDetailError(
            message: _mapFailureToMessage(failure),
            topicId: event.topicId,
          )),
          (posts) {
            // 如果是加载更多，追加帖子
            if (state is DiscoverTopicDetailLoaded && event.page > 1) {
              final currentState = state as DiscoverTopicDetailLoaded;
              final allPosts = [...currentState.posts, ...posts];
              emit(DiscoverTopicDetailLoaded(
                topic: topic,
                posts: allPosts,
                hasReachedMax: posts.length < event.size,
                currentPage: event.page,
              ));
            } else {
              emit(DiscoverTopicDetailLoaded(
                topic: topic,
                posts: posts,
                hasReachedMax: posts.length < event.size,
                currentPage: event.page,
              ));
            }
          },
        );
      },
    );
  }
}
