import 'package:equatable/equatable.dart';
import '../../../../core/models/user_models.dart';

/// 关注列表状态基类
abstract class FollowingListState extends Equatable {
  const FollowingListState();

  @override
  List<Object?> get props => [];
}

/// 初始状态
class FollowingListInitial extends FollowingListState {
  const FollowingListInitial();
}

/// 加载中状态
class FollowingListLoading extends FollowingListState {
  const FollowingListLoading();
}

/// 操作结果
class OperationResult {
  final bool success;
  final String message;
  final int userId;

  const OperationResult({
    required this.success,
    required this.message,
    required this.userId,
  });

  @override
  List<Object?> get props => [success, message, userId];
}

/// 加载完成状态
class FollowingListLoaded extends FollowingListState {
  final List<FollowerUser> users;
  final bool hasMore;
  final int currentPage;
  final bool isLoadingMore;
  final bool isFollowing;
  final OperationResult? operationResult;

  const FollowingListLoaded({
    required this.users,
    required this.hasMore,
    required this.currentPage,
    this.isLoadingMore = false,
    required this.isFollowing,
    this.operationResult,
  });

  FollowingListLoaded copyWith({
    List<FollowerUser>? users,
    bool? hasMore,
    int? currentPage,
    bool? isLoadingMore,
    bool? isFollowing,
    OperationResult? operationResult,
  }) {
    return FollowingListLoaded(
      users: users ?? this.users,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isFollowing: isFollowing ?? this.isFollowing,
      operationResult: operationResult,
    );
  }

  @override
  List<Object?> get props => [users, hasMore, currentPage, isLoadingMore, isFollowing, operationResult];
}

/// 错误状态
class FollowingListError extends FollowingListState {
  final String message;

  const FollowingListError({required this.message});

  @override
  List<Object?> get props => [message];
}