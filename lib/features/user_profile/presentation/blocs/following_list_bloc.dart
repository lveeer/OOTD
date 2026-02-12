import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/user_models.dart';
import '../../../post_detail/domain/usecases/follow_user.dart';
import '../../../post_detail/domain/usecases/unfollow_user.dart';
import '../../domain/usecases/get_followers.dart';
import '../../domain/usecases/get_following.dart';
import 'following_list_event.dart';
import 'following_list_state.dart';

/// 关注列表 Bloc
@Injectable()
class FollowingListBloc extends Bloc<FollowingListEvent, FollowingListState> {
  final GetFollowing getFollowing;
  final GetFollowers getFollowers;
  final FollowUser followUser;
  final UnfollowUser unfollowUser;

  FollowingListBloc({
    required this.getFollowing,
    required this.getFollowers,
    required this.followUser,
    required this.unfollowUser,
  }) : super(const FollowingListInitial()) {
    on<FollowingListLoadRequested>(_onLoadRequested);
    on<FollowingListLoadMoreRequested>(_onLoadMoreRequested);
    on<FollowingListFollowToggled>(_onFollowToggled);
    on<FollowingListClearOperationResult>(_onClearOperationResult);
  }

  Future<void> _onLoadRequested(
    FollowingListLoadRequested event,
    Emitter<FollowingListState> emit,
  ) async {
    emit(const FollowingListLoading());

    final result = event.isFollowing
        ? await getFollowing(GetFollowingParams(
            userId: event.userId,
            page: 1,
            size: 20,
          ))
        : await getFollowers(GetFollowersParams(
            userId: event.userId,
            page: 1,
            size: 20,
          ));

    result.fold(
      (failure) => emit(FollowingListError(message: _mapFailureToMessage(failure))),
      (data) => emit(FollowingListLoaded(
        users: data.items,
        hasMore: data.has_more,
        currentPage: 1,
        isFollowing: event.isFollowing,
      )),
    );
  }

  Future<void> _onLoadMoreRequested(
    FollowingListLoadMoreRequested event,
    Emitter<FollowingListState> emit,
  ) async {
    if (state is! FollowingListLoaded) return;

    final currentState = state as FollowingListLoaded;
    if (!currentState.hasMore) return;

    emit(FollowingListLoaded(
      users: currentState.users,
      hasMore: true,
      currentPage: currentState.currentPage,
      isLoadingMore: true,
      isFollowing: currentState.isFollowing,
    ));

    final result = currentState.isFollowing
        ? await getFollowing(GetFollowingParams(
            userId: event.userId,
            page: currentState.currentPage + 1,
            size: 20,
          ))
        : await getFollowers(GetFollowersParams(
            userId: event.userId,
            page: currentState.currentPage + 1,
            size: 20,
          ));

    result.fold(
      (failure) => emit(FollowingListLoaded(
        users: currentState.users,
        hasMore: false,
        currentPage: currentState.currentPage,
        isFollowing: currentState.isFollowing,
      )),
      (data) => emit(FollowingListLoaded(
        users: [...currentState.users, ...data.items],
        hasMore: data.has_more,
        currentPage: currentState.currentPage + 1,
        isFollowing: currentState.isFollowing,
      )),
    );
  }

  Future<void> _onFollowToggled(
    FollowingListFollowToggled event,
    Emitter<FollowingListState> emit,
  ) async {
    if (state is! FollowingListLoaded) return;

    final currentState = state as FollowingListLoaded;
    final userIndex = currentState.users.indexWhere((u) => u.id == event.userId);

    if (userIndex == -1) return;

    final user = currentState.users[userIndex];
    final isFollowing = user.is_followed;

    print('关注切换: 用户ID=${event.userId}, 当前状态=$isFollowing, 操作=${isFollowing ? "取消关注" : "关注"}');

    final result = isFollowing
        ? await unfollowUser(event.userId.toString())
        : await followUser(event.userId.toString());

    result.fold(
      (failure) {
        print('关注操作失败: ${_mapFailureToMessage(failure)}');
        // 发出带有失败结果的状态
        emit(currentState.copyWith(
          operationResult: OperationResult(
            success: false,
            message: _mapFailureToMessage(failure),
            userId: event.userId,
          ),
        ));
      },
      (_) {
        print('关注操作成功');
        final updatedUsers = List<FollowerUser>.from(currentState.users);
        updatedUsers[userIndex] = FollowerUser(
          id: user.id,
          nickname: user.nickname,
          avatar: user.avatar,
          is_verified: user.is_verified,
          is_followed: !isFollowing,
          followed_at: user.followed_at,
        );
        // 发出带有成功结果的状态
        emit(currentState.copyWith(
          users: updatedUsers,
          operationResult: OperationResult(
            success: true,
            message: isFollowing ? '已取消关注' : '关注成功',
            userId: event.userId,
          ),
        ));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      ServerFailure _ => '服务器错误，请稍后重试',
      NetworkFailure _ => '网络连接失败，请检查网络设置',
      _ => '发生未知错误',
    };
  }

  void _onClearOperationResult(
    FollowingListClearOperationResult event,
    Emitter<FollowingListState> emit,
  ) {
    if (state is FollowingListLoaded) {
      final currentState = state as FollowingListLoaded;
      emit(currentState.copyWith(operationResult: null));
    }
  }
}