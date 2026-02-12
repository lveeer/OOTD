import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../post_detail/presentation/blocs/post_detail_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/models/post_models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../post_detail/presentation/pages/post_detail_page.dart';
import '../../../wallet/presentation/pages/wallet_page.dart';
import '../../domain/entities/user_entity.dart' as userProfile;
import '../../domain/repositories/user_repository.dart';
import 'edit_profile_page.dart';
import 'following_list_page.dart';
import 'settings_page.dart';

class MyProfilePage extends StatefulWidget {
  final AuthRepository authRepository;

  const MyProfilePage({
    super.key,
    required this.authRepository,
  });

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  User? _currentUser;
  bool _isLoading = true;

  // 帖子数据
  List<Post> _posts = [];
  List<Post> _likedPosts = [];
  List<Post> _collectedPosts = [];

  // 加载状态
  bool _isLoadingPosts = false;
  bool _isLoadingLikes = false;
  bool _isLoadingCollections = false;

  // 错误信息
  String? _postsError;
  String? _likesError;
  String? _collectionsError;

  // 当前选中的 Tab
  int _currentTab = 0;

  // UserRepository 实例
  late final UserRepository _userRepository;

  @override
  void initState() {
    super.initState();
    _userRepository = di.getIt<UserRepository>();
    _loadUserData();
  }

  Future<void> _navigateToEditProfile() async {
    if (_currentUser == null) return;

    // 转换为 UserProfile 的 UserEntity
    final userEntity = userProfile.UserEntity(
      id: _currentUser!.id,
      nickname: _currentUser!.nickname,
      avatar: _currentUser!.avatar,
      background: _currentUser!.background,
      bio: _currentUser!.bio,
      phone: _currentUser!.phone,
      email: _currentUser!.email,
      followersCount: _currentUser!.followersCount,
      followingCount: _currentUser!.followingCount,
      postsCount: _currentUser!.postsCount,
      isVerified: _currentUser!.isVerified,
      createdAt: _currentUser!.createdAt,
      updatedAt: _currentUser!.updatedAt,
    );

    // 跳转到编辑资料页面
    final result = await Navigator.push<userProfile.UserEntity>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(user: userEntity),
      ),
    );

    // 如果返回了更新后的用户数据,刷新页面
    if (result != null && mounted) {
      setState(() {
        _currentUser = User(
          id: result.id,
          nickname: result.nickname,
          avatar: result.avatar,
          background: result.background,
          bio: result.bio,
          phone: result.phone,
          email: result.email,
          followersCount: result.followersCount,
          followingCount: result.followingCount,
          postsCount: result.postsCount,
          isVerified: result.isVerified,
          createdAt: result.createdAt,
          updatedAt: result.updatedAt,
        );
      });
    }
  }

  Future<void> _loadUserData() async {
    // 使用真实数据
    final result = await widget.authRepository.getCurrentUser();
    result.fold(
      (failure) {
        // 如果获取失败，使用默认数据
        setState(() {
          _currentUser = User(
            id: 'unknown',
            nickname: '未登录',
            avatar: '',
            background: '',
            bio: '',
            followersCount: 0,
            followingCount: 0,
            postsCount: 0,
            isVerified: false,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          _isLoading = false;
        });
      },
      (userEntity) {
        // 将 UserEntity 转换为 User
        if (userEntity != null) {
          setState(() {
            _currentUser = User(
              id: userEntity.id,
              nickname: userEntity.nickname,
              avatar: userEntity.avatar,
              background: userEntity.background,
              bio: userEntity.bio,
              followersCount: userEntity.followersCount,
              followingCount: userEntity.followingCount,
              postsCount: userEntity.postsCount,
              isVerified: userEntity.isVerified,
              createdAt: userEntity.createdAt,
              updatedAt: userEntity.updatedAt ?? DateTime.now(),
            );
            _isLoading = false;
          });
          // 加载用户帖子数据
          _loadUserPosts();
        } else {
          // userEntity 为 null，显示未登录状态
          setState(() {
            _currentUser = User(
              id: 'unknown',
              nickname: '未登录',
              avatar: '',
              background: '',
              bio: '',
              followersCount: 0,
              followingCount: 0,
              postsCount: 0,
              isVerified: false,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            );
            _isLoading = false;
          });
        }
      },
    );
  }

  /// 加载用户帖子列表
  Future<void> _loadUserPosts() async {
    if (_currentUser == null) return;

    setState(() {
      _isLoadingPosts = true;
      _postsError = null;
    });

    final result = await _userRepository.getUserPosts(
      userId: _currentUser!.id,
      page: 1,
      size: 20,
    );

    result.fold(
      (failure) {
        setState(() {
          _postsError = '加载失败，请重试';
          _isLoadingPosts = false;
        });
      },
      (posts) {
        setState(() {
          _posts = posts;
          _isLoadingPosts = false;
        });
      },
    );
  }

  /// 加载用户喜欢的帖子列表
  Future<void> _loadUserLikes() async {
    if (_currentUser == null) return;

    setState(() {
      _isLoadingLikes = true;
      _likesError = null;
    });

    final result = await _userRepository.getUserLikes(
      userId: _currentUser!.id,
      page: 1,
      size: 20,
    );

    result.fold(
      (failure) {
        setState(() {
          _likesError = '加载失败，请重试';
          _isLoadingLikes = false;
        });
      },
      (posts) {
        setState(() {
          _likedPosts = posts;
          _isLoadingLikes = false;
        });
      },
    );
  }

  /// 加载用户收藏的帖子列表
  Future<void> _loadUserCollections() async {
    if (_currentUser == null) return;

    setState(() {
      _isLoadingCollections = true;
      _collectionsError = null;
    });

    final result = await _userRepository.getUserCollections(
      userId: _currentUser!.id,
      page: 1,
      size: 20,
    );

    result.fold(
      (failure) {
        setState(() {
          _collectionsError = '加载失败，请重试';
          _isLoadingCollections = false;
        });
      },
      (posts) {
        setState(() {
          _collectedPosts = posts;
          _isLoadingCollections = false;
        });
      },
    );
  }

  /// 根据当前 Tab 加载对应数据
  void _loadDataForTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        if (_posts.isEmpty && !_isLoadingPosts) {
          _loadUserPosts();
        }
        break;
      case 1:
        if (_likedPosts.isEmpty && !_isLoadingLikes) {
          _loadUserLikes();
        }
        break;
      case 2:
        if (_collectedPosts.isEmpty && !_isLoadingCollections) {
          _loadUserCollections();
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: _buildUserInfoWithBackground(),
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
            child: _buildWalletCard(),
          ),
          SliverToBoxAdapter(
            child: _buildTabs(),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.white,
      title: const Text('我的'),
      actions: [
        IconButton(
          icon: Icon(PhosphorIcons.gear()),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingsPage(),
              ),
            );
          },
        ),
        IconButton(
          icon: Icon(PhosphorIcons.qrCode()),
          onPressed: () {
            // TODO: 显示二维码
          },
        ),
      ],
    );
  }

  Widget _buildUserInfo() {
    return Column(
      children: [
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            // TODO: 跳转到编辑资料页面
          },
          child: Stack(
            children: [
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
                    _currentUser!.avatar?.isNotEmpty == true
                        ? _currentUser!.avatar!
                        : AppConstants.defaultAvatarUrl,
                  ),
                  backgroundColor: AppColors.grey100,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    PhosphorIcons.pencilSimple(),
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _currentUser!.nickname,
              style: const TextStyle(
                fontSize: AppConstants.fontSizeXL,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (_currentUser!.isVerified)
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
        const SizedBox(height: AppConstants.spacingL),
      ],
    );
  }

  Widget _buildUserInfoWithBackground() {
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
          child: (_currentUser!.background?.isNotEmpty ?? false)
              ? CachedNetworkImage(
                  imageUrl: _currentUser!.background!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 180,
                )
              : null,
        ),
        // 更换背景图按钮
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: _navigateToEditProfile,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
              ),
              child: Icon(
                PhosphorIcons.camera(),
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
        // 用户信息（头像和昵称）
        Column(
          children: [
            const SizedBox(height: 80),
            GestureDetector(
              onTap: _navigateToEditProfile,
              child: Stack(
                children: [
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
                        _currentUser!.avatar?.isNotEmpty == true
                            ? _currentUser!.avatar!
                            : AppConstants.defaultAvatarUrl,
                      ),
                      backgroundColor: AppColors.grey100,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Icon(
                        PhosphorIcons.pencilSimple(),
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _currentUser!.nickname,
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeXL,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (_currentUser!.isVerified)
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

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingL,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('${_currentUser!.postsCount}', '帖子'),
          _buildStatItem(
            '${_currentUser!.followersCount}',
            '粉丝',
            onTap: () => _navigateToFollowersList(),
          ),
          _buildStatItem(
            '${_currentUser!.followingCount}',
            '关注',
            onTap: () => _navigateToFollowingList(),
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

  void _navigateToFollowersList() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FollowingListPage(
          userId: _currentUser!.id,
          userName: _currentUser!.nickname,
          isFollowing: false,
        ),
      ),
    );
  }

  void _navigateToFollowingList() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FollowingListPage(
          userId: _currentUser!.id,
          userName: _currentUser!.nickname,
          isFollowing: true,
        ),
      ),
    );
  }

  Widget _buildBackground() {
    return GestureDetector(
      onTap: () {
        // TODO: 跳转到更换背景图页面
      },
      child: Stack(
        children: [
          Container(
            height: 200,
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
            child: (_currentUser!.background?.isNotEmpty ?? false)
                ? CachedNetworkImage(
                    imageUrl: _currentUser!.background!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                  )
                : null,
          ),
          Positioned(
            bottom: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
              ),
              child: Icon(
                PhosphorIcons.camera(),
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWalletCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingL,
        vertical: AppConstants.spacingM,
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const WalletPage(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(AppConstants.spacingL),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.accent,
                AppColors.accent.withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            boxShadow: AppColors.cardShadow(Theme.of(context).brightness),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Icon(
                  PhosphorIcons.wallet(),
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '我的钱包',
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '可提现 ¥1,234.56',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeS,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                PhosphorIcons.caretRight(),
                color: Colors.white.withOpacity(0.8),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBio() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.spacingL,
        AppConstants.spacingM,
        AppConstants.spacingL,
        AppConstants.spacingL,
      ),
      child: Text(
        _currentUser!.bio ?? '',
        style: TextStyle(
          fontSize: AppConstants.fontSizeM,
          color: AppColors.grey700,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingL),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 130,
            child: OutlinedButton.icon(
              onPressed: _navigateToEditProfile,
              icon: Icon(PhosphorIcons.pencilSimple(), size: 18),
              label: const Text('编辑资料', style: TextStyle(fontSize: 14)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
          const SizedBox(width: AppConstants.spacingM),
          SizedBox(
            width: 130,
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: 分享个人主页
              },
              icon: Icon(PhosphorIcons.shareNetwork(), size: 18),
              label: const Text('分享', style: TextStyle(fontSize: 14)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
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
              setState(() {
                _currentTab = index;
              });
              _loadDataForTab(index);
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
    if (_isLoadingPosts) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_postsError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(_postsError!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadUserPosts,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_posts.isEmpty) {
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

    return _buildPostsGrid(_posts);
  }

  Widget _buildLikesTab() {
    if (_isLoadingLikes) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_likesError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(_likesError!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadUserLikes,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_likedPosts.isEmpty) {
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

    return _buildPostsGrid(_likedPosts);
  }

  Widget _buildCollectionsTab() {
    if (_isLoadingCollections) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_collectionsError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(_collectionsError!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadUserCollections,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_collectedPosts.isEmpty) {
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

    return _buildPostsGrid(_collectedPosts);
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
          if (imageUrl != null && imageUrl.isNotEmpty)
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
}
