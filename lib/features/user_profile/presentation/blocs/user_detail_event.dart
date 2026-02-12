import 'package:equatable/equatable.dart';

abstract class UserDetailEvent extends Equatable {
  const UserDetailEvent();

  @override
  List<Object?> get props => [];
}

/// 加载用户详情
class UserDetailLoadRequested extends UserDetailEvent {
  final String userId;

  const UserDetailLoadRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// 关注/取消关注用户
class UserDetailFollowToggled extends UserDetailEvent {
  const UserDetailFollowToggled();
}

/// 加载用户帖子列表
class UserDetailPostsLoadRequested extends UserDetailEvent {
  final String userId;
  final int page;

  const UserDetailPostsLoadRequested({
    required this.userId,
    this.page = 1,
  });

  @override
  List<Object?> get props => [userId, page];
}

/// 加载用户喜欢列表
class UserDetailLikesLoadRequested extends UserDetailEvent {
  final String userId;
  final int page;

  const UserDetailLikesLoadRequested({
    required this.userId,
    this.page = 1,
  });

  @override
  List<Object?> get props => [userId, page];
}

/// 加载用户收藏列表
class UserDetailCollectionsLoadRequested extends UserDetailEvent {
  final String userId;
  final int page;

  const UserDetailCollectionsLoadRequested({
    required this.userId,
    this.page = 1,
  });

  @override
  List<Object?> get props => [userId, page];
}