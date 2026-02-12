import 'package:equatable/equatable.dart';

/// 关注列表事件基类
abstract class FollowingListEvent extends Equatable {
  const FollowingListEvent();

  @override
  List<Object?> get props => [];
}

/// 加载关注列表事件
class FollowingListLoadRequested extends FollowingListEvent {
  final String userId;
  final bool isFollowing;

  const FollowingListLoadRequested({
    required this.userId,
    required this.isFollowing,
  });

  @override
  List<Object?> get props => [userId, isFollowing];
}

/// 加载更多事件
class FollowingListLoadMoreRequested extends FollowingListEvent {
  final String userId;

  const FollowingListLoadMoreRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// 切换关注状态事件
class FollowingListFollowToggled extends FollowingListEvent {
  final int userId;

  const FollowingListFollowToggled({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// 清除操作结果事件
class FollowingListClearOperationResult extends FollowingListEvent {
  const FollowingListClearOperationResult();
}