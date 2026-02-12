import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/blocs/auth_bloc.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../message/presentation/blocs/chat_bloc.dart';
import '../../../message/presentation/pages/chat_page.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            return _UserProfileContent(user: state.user);
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}

class _UserProfileContent extends StatelessWidget {
  final UserEntity user;

  const _UserProfileContent({required this.user});

  String _generateConversationId(String currentUserId, String otherUserId) {
    // 将两个用户 ID 按字母顺序排序后拼接，确保唯一的 conversationId
    final ids = [currentUserId, otherUserId]..sort();
    return '${ids[0]}_${ids[1]}';
  }

  void _handleMessageButtonPressed(BuildContext context, String currentUserId) {
    final conversationId = _generateConversationId(currentUserId, user.id);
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
            otherUserId: user.id,
            otherUserName: user.nickname,
            otherUserAvatar: user.avatar,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(context),
        SliverToBoxAdapter(
          child: _buildUserInfo(),
        ),
        SliverToBoxAdapter(
          child: _buildStats(),
        ),
        SliverToBoxAdapter(
          child: _buildBio(),
        ),
        SliverToBoxAdapter(
          child: _buildActionButtons(),
        ),
        SliverToBoxAdapter(
          child: _buildTabs(),
        ),
      ],
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Colors.white
          : AppColors.backgroundDark,
      leading: IconButton(
        icon: Icon(PhosphorIcons.arrowLeft()),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: Icon(PhosphorIcons.gear()),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(PhosphorIcons.qrCode()),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildUserInfo() {
    return Column(
      children: [
        const SizedBox(height: 20),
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
        const SizedBox(height: AppConstants.spacingM),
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
      ],
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingL),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('${user.postsCount}', '帖子'),
          _buildStatItem('${user.followersCount}', '粉丝'),
          _buildStatItem('${user.followingCount}', '关注'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeXL,
            fontWeight: FontWeight.bold,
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
    );
  }

  Widget _buildBio() {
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

  Widget _buildActionButtons() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        String currentUserId = '';
        if (authState is AuthAuthenticated) {
          currentUserId = authState.user.id;
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingL),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(PhosphorIcons.userPlus()),
                  label: const Text('关注'),
                ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: currentUserId.isNotEmpty
                      ? () => _handleMessageButtonPressed(context, currentUserId)
                      : null,
                  icon: Icon(PhosphorIcons.chatCircle()),
                  label: const Text('私信'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabs() {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: '帖子'),
              Tab(text: '喜欢'),
              Tab(text: '收藏'),
            ],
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

  Widget _buildLikesTab() {
    return const Center(
      child: Text('喜欢'),
    );
  }

  Widget _buildCollectionsTab() {
    return const Center(
      child: Text('收藏'),
    );
  }
}
