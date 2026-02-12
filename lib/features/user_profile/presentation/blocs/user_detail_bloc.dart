import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/get_user_posts.dart';
import '../../domain/usecases/get_user_likes.dart';
import '../../domain/usecases/get_user_collections.dart';
import '../../../post_detail/domain/usecases/follow_user.dart';
import '../../../post_detail/domain/usecases/unfollow_user.dart';
import 'user_detail_event.dart';
import 'user_detail_state.dart';

/// 用户详情页 Bloc
@Injectable()
class UserDetailBloc extends Bloc<UserDetailEvent, UserDetailState> {
  final GetUserProfile getUserProfile;
  final GetUserPosts getUserPosts;
  final GetUserLikes getUserLikes;
  final GetUserCollections getUserCollections;
  final FollowUser followUser;
  final UnfollowUser unfollowUser;

  UserDetailBloc({
    required this.getUserProfile,
    required this.getUserPosts,
    required this.getUserLikes,
    required this.getUserCollections,
    required this.followUser,
    required this.unfollowUser,
  }) : super(const UserDetailInitial()) {
    on<UserDetailLoadRequested>(_onLoadRequested);
    on<UserDetailFollowToggled>(_onFollowToggled);
    on<UserDetailPostsLoadRequested>(_onPostsLoadRequested);
    on<UserDetailLikesLoadRequested>(_onLikesLoadRequested);
    on<UserDetailCollectionsLoadRequested>(_onCollectionsLoadRequested);
  }

  Future<void> _onLoadRequested(
    UserDetailLoadRequested event,
    Emitter<UserDetailState> emit,
  ) async {
    emit(const UserDetailLoading());

    final result = await getUserProfile(GetUserProfileParams(userId: event.userId));

    await result.fold(
      (failure) async =>
          emit(UserDetailError(message: _mapFailureToMessage(failure))),
      (user) async {
        emit(UserDetailLoaded(user: user));
        // 加载用户帖子列表
        add(UserDetailPostsLoadRequested(userId: event.userId));
      },
    );
  }

  Future<void> _onFollowToggled(
    UserDetailFollowToggled event,
    Emitter<UserDetailState> emit,
  ) async {
    if (state is! UserDetailLoaded) return;

    final currentState = state as UserDetailLoaded;
    final user = currentState.user;

    final result = user.isFollowing
        ? await unfollowUser(user.id)
        : await followUser(user.id);

    result.fold(
      (failure) => emit(UserDetailError(message: _mapFailureToMessage(failure))),
      (_) => emit(currentState.copyWith(
        user: user.copyWith(
          isFollowing: !user.isFollowing,
          followersCount: user.isFollowing
              ? user.followersCount - 1
              : user.followersCount + 1,
        ),
      )),
    );
  }

  Future<void> _onPostsLoadRequested(
    UserDetailPostsLoadRequested event,
    Emitter<UserDetailState> emit,
  ) async {
    if (state is! UserDetailLoaded) return;

    final currentState = state as UserDetailLoaded;
    emit(currentState.copyWith(isLoadingPosts: true, postsError: null));

    final result = await getUserPosts(
      GetUserPostsParams(userId: event.userId, page: event.page),
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isLoadingPosts: false,
        postsError: _mapFailureToMessage(failure),
      )),
      (posts) => emit(currentState.copyWith(
        posts: posts,
        isLoadingPosts: false,
      )),
    );
  }

  Future<void> _onLikesLoadRequested(
    UserDetailLikesLoadRequested event,
    Emitter<UserDetailState> emit,
  ) async {
    if (state is! UserDetailLoaded) return;

    final currentState = state as UserDetailLoaded;
    emit(currentState.copyWith(isLoadingLikes: true, likesError: null));

    final result = await getUserLikes(
      GetUserLikesParams(userId: event.userId, page: event.page),
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isLoadingLikes: false,
        likesError: _mapFailureToMessage(failure),
      )),
      (posts) => emit(currentState.copyWith(
        likedPosts: posts,
        isLoadingLikes: false,
      )),
    );
  }

  Future<void> _onCollectionsLoadRequested(
    UserDetailCollectionsLoadRequested event,
    Emitter<UserDetailState> emit,
  ) async {
    if (state is! UserDetailLoaded) return;

    final currentState = state as UserDetailLoaded;
    emit(currentState.copyWith(isLoadingCollections: true, collectionsError: null));

    final result = await getUserCollections(
      GetUserCollectionsParams(userId: event.userId, page: event.page),
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isLoadingCollections: false,
        collectionsError: _mapFailureToMessage(failure),
      )),
      (posts) => emit(currentState.copyWith(
        collectedPosts: posts,
        isLoadingCollections: false,
      )),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      ServerFailure _ => '服务器错误，请稍后重试',
      NetworkFailure _ => '网络连接失败，请检查网络设置',
      _ => '发生未知错误',
    };
  }
}