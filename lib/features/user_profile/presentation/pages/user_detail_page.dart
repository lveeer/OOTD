import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/models/post_models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/user.dart';
import '../../../auth/presentation/blocs/auth_bloc.dart';
import '../../../message/presentation/blocs/chat_bloc.dart';
import '../../../message/presentation/pages/chat_page.dart';
import '../../../post_detail/presentation/blocs/post_detail_bloc.dart';
import '../../../post_detail/presentation/pages/post_detail_page.dart';
import '../../domain/entities/user_entity.dart';
import '../blocs/user_detail_bloc.dart';
import '../blocs/user_detail_event.dart';
import '../blocs/user_detail_state.dart';
import 'following_list_page.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.getIt<UserDetailBloc>()
        ..add(UserDetailLoadRequested(userId: user.id)),
      child: _UserDetailPageContent(user: user),
    );
  }
}

class _UserDetailPageContent extends StatelessWidget {
  final User user;

  const _UserDetailPageContent({required this.user});

  String _generateConversationId(String currentUserId, String otherUserId) {
    final ids = [currentUserId, otherUserId]..sort();
    return '${ids[0]}_${ids[1]}';
  }

  void _handleMessageButtonPressed(BuildContext context, String currentUserId, UserEntity userEntity) {
    final conversationId = _generateConversationId(currentUserId, userEntity.id);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => ChatBloc(
            getMessages: di.getIt(),
            sendMessage: di.getIt(),
            markMessagesAsRead: di.getIt(),
            webSocketService: di.getIt(),
          ),
          child: ChatPage(
            conversationId: conversationId,
            otherUserId: userEntity.id,
            otherUserName: userEntity.nickname,
            otherUserAvatar: userEntity.avatar,
          ),
        ),
      ),
    );
  }

  void _showMoreOptions(BuildContext context, UserEntity user) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(PhosphorIcons.shareNetwork()),
              title: const Text('分享用户'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 分享用户
              },
            ),
            ListTile(
              leading: Icon(PhosphorIcons.bellSlash()),
              title: const Text('不再接收通知'),
              onTap: () {
                Navigator.pop(context);
                // TODO: 设置通知
              },
            ),
            ListTile(
              leading: Icon(
                PhosphorIcons.warning(),
                color: Colors.red,
              ),
              title: Text(
                '拉黑',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
                _showBlockConfirmDialog(context, user);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showBlockConfirmDialog(BuildContext context, UserEntity user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认拉黑'),
        content: Text('确定要拉黑 ${user.nickname} 吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: 调用拉黑API
              Navigator.of(context).pop();
            },
            child: const Text(
              '拉黑',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UserDetailBloc, UserDetailState>(
        builder: (context, state) {
          if (state is UserDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserDetailError) {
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
                      context.read<UserDetailBloc>().add(
                        UserDetailLoadRequested(userId: user.id),
                      );
                    },
                    child: const Text('重试'),
                  ),
                ],
              ),
            );
          }

          if (state is UserDetailLoaded) {
            return _buildContent(context, state.user);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, UserEntity user) {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(context, user),
        SliverToBoxAdapter(
          child: _buildUserInfoWithBackground(user),
        ),
        SliverToBoxAdapter(
          child: _buildStats(context, user),
        ),
        SliverToBoxAdapter(
          child: _buildBio(user),
        ),
        SliverToBoxAdapter(
          child: _buildActionButtons(context, user),
        ),
        SliverToBoxAdapter(
          child: _buildTabs(context, user),
        ),
      ],
    );
  }

  Widget _buildSliverAppBar(BuildContext context, UserEntity user) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: Icon(PhosphorIcons.arrowLeft()),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: Icon(PhosphorIcons.dotsThree()),
          onPressed: () {
            _showMoreOptions(context, user);
          },
        ),
      ],
    );
  }

  Widget _buildUserInfoWithBackground(UserEntity user) {
    return Stack(
      children: [
        // 背景图
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.accent.withOpacity(0.3),
                AppColors.accent.withOpacity(0.1),
              ],
            ),
          ),
          child: user.background != null
              ? CachedNetworkImage(
                  imageUrl: user.background!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 180,
                )
              : null,
        ),
        // 用户信息（头像和昵称）
        Column(
          children: [
            const SizedBox(height: 80),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundImage: CachedNetworkImageProvider(
                  user.avatar?.isNotEmpty == true
                      ? user.avatar!
                      : AppConstants.defaultAvatarUrl,
                ),
                backgroundColor: AppColors.grey100,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  user.nickname,
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeXL,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (user.isVerified)
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Icon(
                      PhosphorIcons.sealCheck(),
                      color: AppColors.accent,
                      size: 20,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
          ],
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context, UserEntity user) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingL,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('${user.postsCount}', '帖子'),
          _buildStatItem(
            '${user.followersCount}',
            '粉丝',
            onTap: () => _navigateToFollowersList(context, user),
          ),
          _buildStatItem(
            '${user.followingCount}',
            '关注',
            onTap: () => _navigateToFollowingList(context, user),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: AppConstants.fontSizeXL,
              fontWeight: FontWeight.bold,
              color: onTap != null ? AppColors.accent : null,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeS,
              color: AppColors.grey600,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToFollowersList(BuildContext context, UserEntity user) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FollowingListPage(
          userId: user.id,
          userName: user.nickname,
          isFollowing: false,
        ),
      ),
    );
  }

  void _navigateToFollowingList(BuildContext context, UserEntity user) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FollowingListPage(
          userId: user.id,
          userName: user.nickname,
          isFollowing: true,
        ),
      ),
    );
  }

  Widget _buildBio(UserEntity user) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      child: Text(
        user.bio ?? '',
        style: TextStyle(
          fontSize: AppConstants.fontSizeM,
          color: AppColors.grey700,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, UserEntity user) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        String currentUserId = '';
        if (authState is AuthAuthenticated) {
          currentUserId = authState.user.id;
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingL),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 104,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<UserDetailBloc>().add(const UserDetailFollowToggled());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        user.isFollowing ? Colors.grey[300] : AppColors.accent,
                    foregroundColor: user.isFollowing ? Colors.black : Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(
                    user.isFollowing ? PhosphorIcons.check() : PhosphorIcons.userPlus(),
                    size: 18,
                  ),
                  label: Text(user.isFollowing ? '已关注' : '关注',
                      style: const TextStyle(fontSize: 14)),
                ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              SizedBox(
                width: 104,
                child: OutlinedButton.icon(
                  onPressed: currentUserId.isNotEmpty
                      ? () => _handleMessageButtonPressed(context, currentUserId, user)
                      : null,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(PhosphorIcons.chatCircle(), size: 18),
                  label: const Text('私信', style: TextStyle(fontSize: 14)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabs(BuildContext context, UserEntity user) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: const [
              Tab(text: '帖子'),
              Tab(text: '喜欢'),
              Tab(text: '收藏'),
            ],
            onTap: (index) {
              // 切换 Tab 时加载对应数据
              final userId = user.id;
              switch (index) {
                case 0:
                  context.read<UserDetailBloc>().add(
                    UserDetailPostsLoadRequested(userId: userId),
                  );
                  break;
                case 1:
                  context.read<UserDetailBloc>().add(
                    UserDetailLikesLoadRequested(userId: userId),
                  );
                  break;
                case 2:
                  context.read<UserDetailBloc>().add(
                    UserDetailCollectionsLoadRequested(userId: userId),
                  );
                  break;
              }
            },
          ),
          SizedBox(
            height: 400,
            child: TabBarView(
              children: [
                _buildPostsTab(),
                _buildLikesTab(),
                _buildCollectionsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsTab() {
    return BlocBuilder<UserDetailBloc, UserDetailState>(
      builder: (context, state) {
        if (state is! UserDetailLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.isLoadingPosts) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.postsError != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
                const SizedBox(height: 16),
                Text(state.postsError!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<UserDetailBloc>().add(
                      UserDetailPostsLoadRequested(userId: state.user.id),
                    );
                  },
                  child: const Text('重试'),
                ),
              ],
            ),
          );
        }

        if (state.posts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIcons.image(),
                  size: 80,
                  color: AppColors.grey400,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无帖子',
                  style: TextStyle(
                    color: AppColors.grey600,
                    fontSize: AppConstants.fontSizeM,
                  ),
                ),
              ],
            ),
          );
        }

        return _buildPostsGrid(state.posts);
      },
    );
  }

  Widget _buildPostsGrid(List<Post> posts) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.spacingS),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 1,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return _buildPostItem(context, post);
      },
    );
  }

  Widget _buildPostItem(BuildContext context, Post post) {
    final imageUrl = post.images.isNotEmpty ? post.images.first : null;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => PostDetailBloc(
                getPostDetail: di.getIt(),
                likePost: di.getIt(),
                unlikePost: di.getIt(),
                collectPost: di.getIt(),
                uncollectPost: di.getIt(),
                followUser: di.getIt(),
                unfollowUser: di.getIt(),
                getComments: di.getIt(),
                createComment: di.getIt(),
              ),
              child: PostDetailPage(postId: post.id.toString()),
            ),
          ),
        );
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (imageUrl != null)
            CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: AppColors.grey200,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppColors.grey200,
                child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
              ),
            )
          else
            Container(
              color: AppColors.grey200,
              child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
            ),
          // 显示多图标记
          if (post.images.length > 1)
            Positioned(
              top: 4,
              right: 4,
              child: Icon(
                PhosphorIcons.images(),
                color: Colors.white,
                size: 16,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLikesTab() {
    return BlocBuilder<UserDetailBloc, UserDetailState>(
      builder: (context, state) {
        if (state is! UserDetailLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.isLoadingLikes) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.likesError != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
                const SizedBox(height: 16),
                Text(state.likesError!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<UserDetailBloc>().add(
                      UserDetailLikesLoadRequested(userId: state.user.id),
                    );
                  },
                  child: const Text('重试'),
                ),
              ],
            ),
          );
        }

        if (state.likedPosts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIcons.heart(),
                  size: 80,
                  color: AppColors.grey400,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无喜欢',
                  style: TextStyle(
                    color: AppColors.grey600,
                    fontSize: AppConstants.fontSizeM,
                  ),
                ),
              ],
            ),
          );
        }

        return _buildPostsGrid(state.likedPosts);
      },
    );
  }

  Widget _buildCollectionsTab() {
    return BlocBuilder<UserDetailBloc, UserDetailState>(
      builder: (context, state) {
        if (state is! UserDetailLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.isLoadingCollections) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.collectionsError != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
                const SizedBox(height: 16),
                Text(state.collectionsError!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<UserDetailBloc>().add(
                      UserDetailCollectionsLoadRequested(userId: state.user.id),
                    );
                  },
                  child: const Text('重试'),
                ),
              ],
            ),
          );
        }

        if (state.collectedPosts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIcons.bookmark(),
                  size: 80,
                  color: AppColors.grey400,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无收藏',
                  style: TextStyle(
                    color: AppColors.grey600,
                    fontSize: AppConstants.fontSizeM,
                  ),
                ),
              ],
            ),
          );
        }

        return _buildPostsGrid(state.collectedPosts);
      },
    );
  }
}