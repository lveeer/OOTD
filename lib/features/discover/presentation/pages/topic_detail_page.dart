import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/entities/topic_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../blocs/discover_bloc.dart';
import '../../../post_detail/presentation/pages/post_detail_page.dart';
import '../../../post_detail/presentation/blocs/post_detail_bloc.dart';

class TopicDetailPage extends StatelessWidget {
  final String topicId;
  final String? topicSlug;
  final String? topicName;

  const TopicDetailPage({
    super.key,
    required this.topicId,
    this.topicSlug,
    this.topicName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.getIt<DiscoverBloc>(),
      child: _TopicDetailPageContent(
        topicId: topicId,
        topicSlug: topicSlug,
        topicName: topicName,
      ),
    );
  }
}

class _TopicDetailPageContent extends StatefulWidget {
  final String topicId;
  final String? topicSlug;
  final String? topicName;

  const _TopicDetailPageContent({
    required this.topicId,
    this.topicSlug,
    this.topicName,
  });

  @override
  State<_TopicDetailPageContent> createState() => _TopicDetailPageContentState();
}

class _TopicDetailPageContentState extends State<_TopicDetailPageContent> {
  int _currentTabIndex = 0;
  final ScrollController _scrollController = ScrollController();

  int get _topicIdInt => int.tryParse(widget.topicId) ?? 0;

  @override
  void initState() {
    super.initState();
    _loadData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _loadData() {
    context.read<DiscoverBloc>().add(DiscoverTopicPostsFetchRequested(
      topicId: _topicIdInt,
      page: 1,
      sortBy: _currentTabIndex == 1 ? 'hot' : 'latest',
    ));
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMorePosts();
    }
  }

  void _loadMorePosts() {
    final state = context.read<DiscoverBloc>().state;
    if (state is DiscoverTopicDetailLoaded && 
        !state.isLoadingMore && 
        !state.hasReachedMax) {
      context.read<DiscoverBloc>().add(DiscoverTopicPostsFetchRequested(
        topicId: _topicIdInt,
        page: state.currentPage + 1,
        sortBy: _currentTabIndex == 1 ? 'hot' : 'latest',
      ));
    }
  }

  void _onTabChanged(int index) {
    if (_currentTabIndex != index) {
      setState(() {
        _currentTabIndex = index;
      });
      _loadData();
    }
  }

  void _toggleFollow(TopicEntity topic) {
    final topicId = int.tryParse(topic.id);
    if (topicId == null) return;
    context.read<DiscoverBloc>().add(DiscoverTopicFollowToggled(topicId: topicId));
  }

  void _onRefresh() {
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Scaffold(
      body: BlocBuilder<DiscoverBloc, DiscoverState>(
        builder: (context, state) {
          if (state is DiscoverTopicDetailLoading) {
            return const LoadingWidget(message: '加载中...');
          }

          if (state is DiscoverTopicDetailError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    PhosphorIcons.warningCircle(),
                    size: 48,
                    color: AppColors.grey400,
                  ),
                  const SizedBox(height: AppConstants.spacingM),
                  Text(
                    state.message,
                    style: const TextStyle(
                      fontSize: AppConstants.fontSizeM,
                      color: AppColors.grey600,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingM),
                  ElevatedButton(
                    onPressed: _onRefresh,
                    child: const Text('重试'),
                  ),
                ],
              ),
            );
          }

          if (state is DiscoverTopicDetailLoaded) {
            final topic = state.topic;
            final posts = state.posts;

            return CustomScrollView(
              controller: _scrollController,
              slivers: [
                _buildAppBar(context, topic, labelColor),
                SliverToBoxAdapter(
                  child: _buildTopicInfo(context, topic),
                ),
                SliverToBoxAdapter(
                  child: _buildTabBar(context, labelColor, secondaryLabelColor),
                ),
                _buildPostsList(context, posts, state.isLoadingMore),
              ],
            );
          }

          // 默认状态：显示加载中
          return const LoadingWidget(message: '加载中...');
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, TopicEntity topic, Color labelColor) {
    final brightness = Theme.of(context).brightness;

    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          topic.name,
          style: TextStyle(
            color: labelColor,
            shadows: [
              Shadow(
                color: brightness == Brightness.light
                    ? Colors.black.withOpacity(0.3)
                    : Colors.black.withOpacity(0.5),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        background: topic.coverImage != null && topic.coverImage!.isNotEmpty
            ? Image.network(
                topic.coverImage!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _buildDefaultBackground(brightness),
              )
            : _buildDefaultBackground(brightness),
      ),
      actions: [
        IconButton(
          icon: Icon(
            PhosphorIcons.shareNetwork(),
            color: labelColor,
          ),
          onPressed: () {
            // TODO: 实现分享功能
          },
        ),
      ],
    );
  }

  Widget _buildDefaultBackground(Brightness brightness) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: brightness == Brightness.light
              ? [
                  const Color(0xFF6366F1),
                  const Color(0xFF8B5CF6),
                ]
              : [
                  const Color(0xFF4F46E5),
                  const Color(0xFF7C3AED),
                ],
        ),
      ),
      child: Center(
        child: Icon(
          PhosphorIcons.hash(),
          size: 80,
          color: Colors.white.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildTopicInfo(BuildContext context, TopicEntity topic) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);

    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.separatorColor(brightness),
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (topic.isOfficial) ...[
                Icon(
                  PhosphorIcons.sealCheck(),
                  color: Colors.blue,
                  size: 16,
                ),
                const SizedBox(width: AppConstants.spacingXS),
              ],
              Expanded(
                child: Text(
                  topic.description ?? '分享你的穿搭灵感',
                  style: TextStyle(
                    color: labelColor,
                    fontSize: AppConstants.fontSizeM,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spacingM),
          Row(
            children: [
              _buildStatItem(
                context,
                icon: PhosphorIcons.users(),
                label: _formatCount(topic.followersCount),
                sublabel: '关注',
              ),
              const SizedBox(width: AppConstants.spacingL),
              _buildStatItem(
                context,
                icon: PhosphorIcons.article(),
                label: _formatCount(topic.postCount),
                sublabel: '帖子',
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _toggleFollow(topic),
                icon: Icon(
                  PhosphorIcons.userPlus(),
                  size: 16,
                ),
                label: const Text('关注'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: brightness == Brightness.light
                      ? Colors.black
                      : Colors.white,
                  foregroundColor: brightness == Brightness.light
                      ? Colors.white
                      : Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingM,
                    vertical: AppConstants.spacingS,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String sublabel,
  }) {
    final brightness = Theme.of(context).brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Column(
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: secondaryLabelColor,
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: labelColor,
                fontSize: AppConstants.fontSizeM,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          sublabel,
          style: TextStyle(
            color: secondaryLabelColor,
            fontSize: AppConstants.fontSizeXS,
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar(BuildContext context, Color labelColor, Color secondaryLabelColor) {
    final brightness = Theme.of(context).brightness;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.separatorColor(brightness),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTabItem(context, '帖子', 0, labelColor, secondaryLabelColor),
          ),
          Expanded(
            child: _buildTabItem(context, '精选', 1, labelColor, secondaryLabelColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(
    BuildContext context,
    String label,
    int index,
    Color labelColor,
    Color secondaryLabelColor,
  ) {
    final isSelected = _currentTabIndex == index;

    return GestureDetector(
      onTap: () => _onTabChanged(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? labelColor : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? labelColor : secondaryLabelColor,
            fontSize: AppConstants.fontSizeM,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildPostsList(BuildContext context, List<PostEntity> posts, bool isLoadingMore) {
    final brightness = Theme.of(context).brightness;
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final labelColor = AppColors.labelColor(brightness);

    if (posts.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                PhosphorIcons.article(),
                size: 64,
                color: secondaryLabelColor,
              ),
              const SizedBox(height: AppConstants.spacingM),
              Text(
                '暂无帖子',
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index == posts.length) {
              return isLoadingMore
                  ? const Padding(
                      padding: EdgeInsets.all(AppConstants.spacingM),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : const SizedBox.shrink();
            }
            return _buildPostItem(context, posts[index]);
          },
          childCount: posts.length + (isLoadingMore ? 1 : 0),
        ),
      ),
    );
  }

  Widget _buildPostItem(BuildContext context, PostEntity post) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(
          color: AppColors.separatorColor(brightness),
          width: 0.5,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => di.getIt<PostDetailBloc>(),
                child: PostDetailPage(postId: post.id),
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 作者信息
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: post.author.avatar != null
                        ? NetworkImage(post.author.avatar!)
                        : null,
                    child: post.author.avatar == null
                        ? Text(
                            post.author.nickname.isNotEmpty
                                ? post.author.nickname[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: labelColor,
                              fontSize: AppConstants.fontSizeS,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: AppConstants.spacingS),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.author.nickname,
                          style: TextStyle(
                            color: labelColor,
                            fontSize: AppConstants.fontSizeS,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _formatTime(post.createdAt),
                          style: TextStyle(
                            color: secondaryLabelColor,
                            fontSize: AppConstants.fontSizeXS,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingS),
              // 内容
              if (post.content.isNotEmpty)
                Text(
                  post.content,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: AppConstants.fontSizeM,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              // 图片
              if (post.images.isNotEmpty) ...[
                const SizedBox(height: AppConstants.spacingS),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  child: Image.network(
                    post.images.first,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: double.infinity,
                      height: 200,
                      color: AppColors.separatorColor(brightness),
                      child: Icon(
                        PhosphorIcons.image(),
                        color: secondaryLabelColor,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppConstants.spacingS),
              // 互动统计
              Row(
                children: [
                  _buildInteractionItem(
                    context,
                    icon: PhosphorIcons.heart(),
                    count: post.likesCount,
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  _buildInteractionItem(
                    context,
                    icon: PhosphorIcons.chat(),
                    count: post.commentsCount,
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  _buildInteractionItem(
                    context,
                    icon: PhosphorIcons.share(),
                    count: post.sharesCount,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInteractionItem(
    BuildContext context, {
    required IconData icon,
    required int count,
  }) {
    final brightness = Theme.of(context).brightness;
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Row(
      children: [
        Icon(
          icon,
          color: secondaryLabelColor,
          size: 16,
        ),
        const SizedBox(width: 4),
        Text(
          _formatCount(count),
          style: TextStyle(
            color: secondaryLabelColor,
            fontSize: AppConstants.fontSizeXS,
          ),
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 10000) {
      return '${(count / 10000).toStringAsFixed(1)}万';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 1) {
      return '刚刚';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}分钟前';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}小时前';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}天前';
    } else {
      return '${time.month}月${time.day}日';
    }
  }
}