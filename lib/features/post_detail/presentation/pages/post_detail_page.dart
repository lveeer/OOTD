import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/models/user.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/empty_widget.dart';
import '../../../../shared/services/browse_history_service.dart';
import '../blocs/post_detail_bloc.dart';
import '../blocs/post_detail_event.dart';
import '../blocs/post_detail_state.dart';
import '../widgets/product_card.dart';
import '../widgets/comment_item.dart';
import '../../../user_profile/presentation/pages/user_detail_page.dart';

/// 帖子详情页
class PostDetailPage extends StatefulWidget {
  final String postId;

  const PostDetailPage({
    super.key,
    required this.postId,
  });

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  bool _isExpanded = false;
  dynamic _selectedTag;
  bool _historySaved = false;

  @override
  void initState() {
    super.initState();
    context
        .read<PostDetailBloc>()
        .add(PostDetailLoadRequested(postId: widget.postId));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _focusCommentInput() {
    _commentFocusNode.requestFocus();
  }

  /// 保存浏览历史
  Future<void> _saveBrowseHistory(PostDetailLoaded state) async {
    final post = state.post;
    await BrowseHistoryService.instance.addHistory(
      BrowseHistoryItem(
        postId: int.tryParse(post.id) ?? 0,
        coverImage: post.images.isNotEmpty ? post.images.first.url ?? post.images.first.path : null,
        content: post.content,
        likeCount: post.likesCount,
        commentCount: post.commentsCount,
        viewedAt: DateTime.now(),
        authorName: post.author.nickname,
        authorAvatar: post.author.avatar,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: const Text(
          '帖子详情',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(),
            color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              PhosphorIcons.dotsThree(),
              color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
            ),
            onPressed: () {
              // 更多选项
            },
          ),
        ],
      ),
      body: BlocConsumer<PostDetailBloc, PostDetailState>(
        listener: (context, state) {
          // 保存浏览历史（只保存一次）
          if (state is PostDetailLoaded && !_historySaved) {
            _historySaved = true;
            _saveBrowseHistory(state);
          }
        },
        builder: (context, state) {
          if (state is PostDetailLoading) {
            return const LoadingWidget();
          }

          if (state is PostDetailError) {
            return EmptyWidget(
              message: state.message,
              onRefresh: () {
                context.read<PostDetailBloc>().add(
                      PostDetailLoadRequested(postId: widget.postId),
                    );
              },
            );
          }

          if (state is PostDetailLoaded) {
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    children: [
                      // Hero动画图片头图
                      _buildImageHero(state, isDark),
                      // 用户信息栏
                      _buildUserInfo(state, isDark),
                      // 文案区域
                      _buildContent(state, isDark),
                      // 话题标签
                      if (state.post.topics.isNotEmpty)
                        _buildTopics(state, isDark),
                      // 商品列表
                      if (state.post.tags.isNotEmpty)
                        _buildProductList(state, isDark),
                      // 评论区域
                      _buildCommentsSection(state, isDark),
                      const SizedBox(height: 80), // 为底部操作栏留出空间
                    ],
                  ),
                ),
                // 底部固定操作栏
                _buildBottomActionBar(state, isDark),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildImageHero(PostDetailLoaded state, bool isDark) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.55,
      ),
      color: isDark
          ? AppColors.darkSecondaryBackground
          : AppColors.lightSecondaryBackground,
      child: PageView.builder(
        itemCount: state.post.images.length,
        itemBuilder: (context, index) {
          final mediaFile = state.post.images[index];
          final imageUrl = mediaFile.url ?? mediaFile.path;
          return Stack(
            children: [
              // 图片
              Center(
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      )
                    : Container(
                        color: isDark
                            ? AppColors.darkFill
                            : AppColors.lightFill,
                        child: Icon(
                          PhosphorIcons.image(),
                          size: 48,
                          color: isDark
                              ? AppColors.darkTertiaryLabel
                              : AppColors.lightTertiaryLabel,
                        ),
                      ),
              ),
              // 标签叠加层
              ...state.post.tags
                  .where((tag) => tag.imageIndex == index)
                  .map((tag) => _buildTag(tag, isDark, state)),
              // 图片指示器
              if (state.post.images.length > 1)
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        state.post.images.length,
                        (i) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == index ? 6 : 5,
                          height: i == index ? 6 : 5,
                          decoration: BoxDecoration(
                            color: i == index
                                ? (isDark ? Colors.white : Colors.black)
                                : (isDark
                                    ? Colors.white.withOpacity(0.4)
                                    : Colors.black.withOpacity(0.3)),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTag(tag, bool isDark, PostDetailLoaded state) {
    return Positioned(
      left: tag.relativePosition.dx * MediaQuery.of(context).size.width,
      top:
          tag.relativePosition.dy * (MediaQuery.of(context).size.height * 0.55),
      child: GestureDetector(
        onTap: () {
          // 点击标签显示商品弹窗
          _showProductDialog(tag, isDark);
        },
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isDark ? Colors.black : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.3)
                  : Colors.black.withOpacity(0.1),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.tag(),
              size: 14,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  void _showProductDialog(tag, bool isDark) {
    setState(() {
      _selectedTag = tag;
    });

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSecondaryBackground : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border(
              top: BorderSide(
                color:
                    isDark ? AppColors.darkSeparator : AppColors.lightSeparator,
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 顶部拖动指示器
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 32,
                  height: 3,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkTertiaryLabel
                        : AppColors.lightTertiaryLabel,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // 商品卡片
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ProductCard(
                    product: tag.product,
                    showCommission: true,
                  ),
                ),
                // 关闭按钮
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _selectedTag = null;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 12),
                      decoration: BoxDecoration(
                        color:
                            isDark ? AppColors.darkFill : AppColors.lightFill,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '关闭',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.darkLabel
                              : AppColors.lightLabel,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((_) {
      setState(() {
        _selectedTag = null;
      });
    });
  }

  Widget _buildUserInfo(PostDetailLoaded state, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSecondaryBackground : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkSeparator : AppColors.lightSeparator,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // 头像 - 可点击跳转
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => UserDetailPage(user: state.post.author),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.08),
                  width: 1,
                ),
              ),
              child: CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(
                  state.post.author.avatar?.isNotEmpty == true
                      ? state.post.author.avatar!
                      : AppConstants.defaultAvatarUrl,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // 用户信息 - 可点击跳转
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        UserDetailPage(user: state.post.author),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        state.post.author.nickname,
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeM + 1,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkLabel
                              : AppColors.lightLabel,
                          letterSpacing: -0.2,
                        ),
                      ),
                      if (state.post.author.isVerified) ...[
                        const SizedBox(width: 6),
                        Icon(
                          PhosphorIcons.sealCheck(),
                          size: 16,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${state.post.author.followersCount} 粉丝 · ${state.post.author.postsCount} 帖子',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeXS,
                      color: isDark
                          ? AppColors.darkTertiaryLabel
                          : AppColors.lightTertiaryLabel,
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // 关注按钮
          GestureDetector(
            onTap: () {
              context
                  .read<PostDetailBloc>()
                  .add(const PostDetailFollowToggled());
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: state.post.author.isFollowing
                    ? (isDark ? AppColors.darkFill : AppColors.lightFill)
                    : (isDark ? Colors.white : Colors.black),
                border: Border.all(
                  color: isDark ? AppColors.darkSeparator : AppColors.lightSeparator,
                  width: state.post.author.isFollowing ? 1 : 0,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                state.post.author.isFollowing ? '已关注' : '关注',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: state.post.author.isFollowing
                      ? (isDark ? AppColors.darkLabel : AppColors.lightLabel)
                      : (isDark ? Colors.black : Colors.white),
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(PostDetailLoaded state, bool isDark) {
    final content = state.post.content;
    if (content.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            content,
            maxLines: _isExpanded ? null : 3,
            overflow: _isExpanded ? null : TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppConstants.fontSizeM,
              color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
              height: 1.6,
            ),
          ),
          if (content.length > 100)
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _isExpanded ? '收起' : '展开全文',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeS,
                    color: isDark
                        ? AppColors.darkTertiaryLabel
                        : AppColors.lightTertiaryLabel,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopics(PostDetailLoaded state, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: state.post.topics.map((topic) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkFill : AppColors.lightFill,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '#$topic',
              style: TextStyle(
                fontSize: AppConstants.fontSizeS,
                color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProductList(PostDetailLoaded state, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                PhosphorIcons.shoppingBag(),
                size: 20,
                color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
              ),
              const SizedBox(width: 8),
              Text(
                '商品推荐',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeL,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
                  letterSpacing: -0.2,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkFill : AppColors.lightFill,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${state.post.tags.length}件',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeS,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemCount: state.post.tags.length,
            itemBuilder: (context, index) {
              final tag = state.post.tags[index];
              return ProductCard(
                product: tag.product,
                showCommission: true,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(PostDetailLoaded state, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 评论标题 - 简洁风格
          Row(
            children: [
              Icon(
                PhosphorIcons.chatCircle(),
                size: 22,
                color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
              ),
              const SizedBox(width: 10),
              Text(
                '评论',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeL + 1,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
                  letterSpacing: -0.2,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkFill : AppColors.lightFill,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${state.post.commentsCount}',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeS,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (state.comments.isEmpty)
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSecondaryBackground
                      : AppColors.lightSecondaryBackground,
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Column(
                  children: [
                    // 图标容器 - 扁平化设计
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkFill
                            : AppColors.lightFill,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        PhosphorIcons.chatTeardropText(),
                        size: 32,
                        color: isDark
                            ? AppColors.darkTertiaryLabel
                            : AppColors.lightTertiaryLabel,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '暂无评论',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeL,
                        fontWeight: FontWeight.w600,
                        color:
                            isDark ? AppColors.darkLabel : AppColors.lightLabel,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '快来留下你的第一条评论吧',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        color: isDark
                            ? AppColors.darkTertiaryLabel
                            : AppColors.lightTertiaryLabel,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 发表评论引导 - 扁平化按钮
                    GestureDetector(
                      onTap: () {
                        // 聚焦到底部评论输入框
                        _focusCommentInput();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white : Colors.black,
                          borderRadius: BorderRadius.circular(AppConstants.radiusM),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              PhosphorIcons.pencilSimple(),
                              size: 16,
                              color: isDark ? Colors.black : Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '发表评论',
                              style: TextStyle(
                                fontSize: AppConstants.fontSizeS + 1,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.black : Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.comments.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final comment = state.comments[index];
                return _buildCommentItem(comment, isDark);
              },
            ),
        ],
      ),
    );
  }

    Widget _buildCommentItem(Map<String, dynamic> comment, bool isDark) {

      return CommentItem(

        comment: comment,

        isDark: isDark,

        onLike: () {

          // TODO: 实现评论点赞功能

        },

        onReply: () {

          // TODO: 实现回复评论功能

          _focusCommentInput();

        },

              onUserTap: () {

                final author = comment['author'] is Map<String, dynamic>

                    ? comment['author'] as Map<String, dynamic>

                    : <String, dynamic>{};

                if (author.isNotEmpty) {

                  final user = User(

                    id: author['id']?.toString() ?? '',

                    nickname: author['nickname']?.toString() ?? '匿名用户',

                    avatar: author['avatar']?.toString(),

                    followersCount: (author['followersCount'] as num?)?.toInt() ?? 0,

                    followingCount: (author['followingCount'] as num?)?.toInt() ?? 0,

                    postsCount: (author['postsCount'] as num?)?.toInt() ?? 0,

                    isVerified: author['isVerified'] == true,

                    isFollowing: author['isFollowing'] == true,

                    createdAt: DateTime.now(),

                  );

                  Navigator.of(context).push(

                    MaterialPageRoute(

                      builder: (context) => UserDetailPage(user: user),

                    ),

                  );

                }

              },

      );

    }

  Widget _buildBottomActionBar(PostDetailLoaded state, bool isDark) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: 10 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSecondaryBackground : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkSeparator : AppColors.lightSeparator,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // 评论输入框
          Expanded(
            child: CommentInput(
              controller: _commentController,
              focusNode: _commentFocusNode,
              isDark: isDark,
              hintText: '说点什么...',
              onSubmit: _submitComment,
            ),
          ),
          const SizedBox(width: 16),
          // 点赞按钮
          _buildActionButton(
            icon: state.post.isLiked
                ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                : PhosphorIcons.heart(),
            color: state.post.isLiked
                ? const Color(0xFFFF2442)
                : (isDark ? AppColors.darkLabel : AppColors.lightLabel),
            onTap: () {
              context.read<PostDetailBloc>().add(const PostDetailLikeToggled());
            },
          ),
          // 收藏按钮
          _buildActionButton(
            icon: state.post.isCollected
                ? PhosphorIcons.star(PhosphorIconsStyle.fill)
                : PhosphorIcons.star(),
            color: state.post.isCollected
                ? const Color(0xFFFFB800)
                : (isDark ? AppColors.darkLabel : AppColors.lightLabel),
            onTap: () {
              context
                  .read<PostDetailBloc>()
                  .add(const PostDetailCollectToggled());
            },
          ),
          // 分享按钮
          _buildActionButton(
            icon: PhosphorIcons.shareNetwork(),
            color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
            onTap: () {
              context
                  .read<PostDetailBloc>()
                  .add(const PostDetailShareRequested());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 24,
          color: color,
        ),
      ),
    );
  }

  void _submitComment() {
    final content = _commentController.text.trim();
    if (content.isEmpty) return;

    context.read<PostDetailBloc>().add(
      PostDetailCommentSubmitted(content: content),
    );
    _commentController.clear();
    setState(() {});
  }

  String _formatTime(dynamic time) {
    if (time is DateTime) {
      final now = DateTime.now();
      final difference = now.difference(time);

      if (difference.inMinutes < 1) {
        return '刚刚';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes}分钟前';
      } else if (difference.inHours < 24) {
        return '${difference.inHours}小时前';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}天前';
      } else {
        return '${time.month}月${time.day}日';
      }
    }
    return '';
  }
}
