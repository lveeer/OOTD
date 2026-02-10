import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/topic_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/discover_repository.dart';

part 'discover_event.dart';
part 'discover_state.dart';

@injectable
class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  final DiscoverRepository repository;

  DiscoverBloc(this.repository) : super(DiscoverInitial()) {
    on<DiscoverFetchRequested>(_onDiscoverFetchRequested);
    on<DiscoverRefreshRequested>(_onDiscoverRefreshRequested);
    on<DiscoverSearchRequested>(_onDiscoverSearchRequested);
    on<DiscoverTopicToggled>(_onDiscoverTopicToggled);
    on<DiscoverUserFollowToggled>(_onDiscoverUserFollowToggled);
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
                  followedUsers: const {},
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
      followedUsers: currentState.followedUsers,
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
    final updatedFollowedUsers = Set<String>.from(currentState.followedUsers);
    final isFollowing = updatedFollowedUsers.contains(event.userId);

    final result = isFollowing
        ? await repository.unfollowUser(event.userId)
        : await repository.followUser(event.userId);

    result.fold(
      (failure) => emit(DiscoverError(message: _mapFailureToMessage(failure))),
      (_) {
        if (isFollowing) {
          updatedFollowedUsers.remove(event.userId);
        } else {
          updatedFollowedUsers.add(event.userId);
        }
        emit(currentState.copyWith(followedUsers: updatedFollowedUsers));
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
}
