import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/models/user_models.dart' as core_models;
import '../../../../shared/models/user.dart';
import '../blocs/following_list_bloc.dart';
import '../blocs/following_list_event.dart';
import '../blocs/following_list_state.dart';
import 'user_detail_page.dart';

/// 关注列表页面
class FollowingListPage extends StatelessWidget {
  final String userId;
  final String userName;
  final bool isFollowing;

  const FollowingListPage({
    super.key,
    required this.userId,
    required this.userName,
    required this.isFollowing,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.getIt<FollowingListBloc>()
        ..add(FollowingListLoadRequested(
          userId: userId,
          isFollowing: isFollowing,
        )),
      child: _FollowingListPageContent(
        userId: userId,
        userName: userName,
      ),
    );
  }
}

class _FollowingListPageContent extends StatelessWidget {
  final String userId;
  final String userName;

  const _FollowingListPageContent({
    required this.userId,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    final isFollowing = context.select(
      (FollowingListBloc bloc) => bloc.state is FollowingListLoaded
          ? (bloc.state as FollowingListLoaded).isFollowing
          : true,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('$userName的${isFollowing ? '关注' : '粉丝'}'),
      ),
      body: BlocConsumer<FollowingListBloc, FollowingListState>(
        listener: (context, state) {
          if (state is FollowingListLoaded && state.operationResult != null) {
            final result = state.operationResult!;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(result.message),
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
                backgroundColor: result.success ? Colors.green : Colors.red,
              ),
            );
            // 清除操作结果，避免重复显示
            context.read<FollowingListBloc>().add(const FollowingListClearOperationResult());
          }
        },
        builder: (context, state) {
          if (state is FollowingListLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FollowingListError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<FollowingListBloc>().add(
                        FollowingListLoadRequested(
                          userId: userId,
                          isFollowing: isFollowing,
                        ),
                      );
                    },
                    child: const Text('重试'),
                  ),
                ],
              ),
            );
          }

          if (state is FollowingListLoaded) {
            if (state.users.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isFollowing ? PhosphorIcons.userPlus() : PhosphorIcons.users(),
                      size: 80,
                      color: AppColors.grey400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isFollowing ? '暂无关注' : '暂无粉丝',
                      style: TextStyle(
                        color: AppColors.grey600,
                        fontSize: AppConstants.fontSizeM,
                      ),
                    ),
                  ],
                ),
              );
            }

            return NotificationListener<ScrollNotification>(
              onNotification: (scrollInfo) {
                if (state.hasMore &&
                    !state.isLoadingMore &&
                    scrollInfo.metrics.pixels >=
                        scrollInfo.metrics.maxScrollExtent - 200) {
                  context.read<FollowingListBloc>().add(
                    FollowingListLoadMoreRequested(userId: userId),
                  );
                }
                return false;
              },
              child: ListView.separated(
                itemCount: state.users.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: AppColors.grey200,
                  indent: 80,
                ),
                itemBuilder: (context, index) {
                  if (index >= state.users.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final user = state.users[index];
                  return _UserListItem(
                    user: user,
                    isCurrentUserList: isFollowing,
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

/// 用户列表项
class _UserListItem extends StatelessWidget {
  final core_models.FollowerUser user;
  final bool isCurrentUserList;

  const _UserListItem({
    required this.user,
    required this.isCurrentUserList,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FollowingListBloc, FollowingListState>(
      builder: (context, state) {
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingL,
            vertical: AppConstants.spacingS,
          ),
          leading: CircleAvatar(
            radius: 24,
            backgroundImage: user.avatar != null && user.avatar!.isNotEmpty
                ? CachedNetworkImageProvider(user.avatar!)
                : null,
            child: user.avatar == null || user.avatar!.isEmpty
                ? const Icon(Icons.person)
                : null,
          ),
          title: Row(
            children: [
              Flexible(
                child: Text(
                  user.nickname ?? '用户${user.id}',
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeM,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (user.is_verified)
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Icon(
                    PhosphorIcons.sealCheck(),
                    color: AppColors.accent,
                    size: 16,
                  ),
                ),
            ],
          ),
          trailing: isCurrentUserList
              ? _FollowButton(
                  isFollowing: user.is_followed,
                  onTap: () {
                    context.read<FollowingListBloc>().add(
                      FollowingListFollowToggled(userId: user.id),
                    );
                  },
                )
              : null,
          onTap: () {
            final userEntity = User(
              id: user.id.toString(),
              nickname: user.nickname ?? '用户${user.id}',
              avatar: user.avatar,
              followersCount: 0,
              followingCount: 0,
              postsCount: 0,
              isVerified: user.is_verified,
              isFollowing: user.is_followed,
              createdAt: DateTime.now(),
            );
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => UserDetailPage(user: userEntity),
              ),
            );
          },
        );
      },
    );
  }
}

/// 关注按钮
class _FollowButton extends StatelessWidget {
  final bool isFollowing;
  final VoidCallback onTap;

  const _FollowButton({
    required this.isFollowing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isFollowing ? AppColors.grey200 : AppColors.accent,
          borderRadius: BorderRadius.circular(20),
          border: isFollowing
              ? Border.all(color: AppColors.grey300)
              : null,
        ),
        child: Text(
          isFollowing ? '已关注' : '关注',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isFollowing ? AppColors.grey700 : Colors.white,
          ),
        ),
      ),
    );
  }
}