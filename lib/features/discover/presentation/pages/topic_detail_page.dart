import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/usecases/follow_topic.dart';
import '../../domain/usecases/unfollow_topic.dart';

class TopicDetailPage extends StatefulWidget {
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
  State<TopicDetailPage> createState() => _TopicDetailPageState();
}

class _TopicDetailPageState extends State<TopicDetailPage> {
  bool _isLoading = true;
  bool _isFollowing = false;
  TopicDetail? _topicDetail;

  @override
  void initState() {
    super.initState();
    _loadTopicDetail();
  }

  void _loadTopicDetail() {
    setState(() {
      _isLoading = true;
    });
    // TODO: 实现加载话题详情的逻辑
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
        _topicDetail = TopicDetail(
          id: widget.topicId,
          name: widget.topicName ?? '话题名称',
          slug: widget.topicSlug ?? 'topic-slug',
          description: '这是一个热门话题，分享你的穿搭灵感',
          coverImage: null,
          followersCount: 12580,
          postsCount: 8920,
          isOfficial: true,
          status: 'active',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now(),
        );
      });
    });
  }

  void _toggleFollow() async {
    setState(() {
      _isFollowing = !_isFollowing;
    });

    final topicId = int.tryParse(widget.topicId);
    if (topicId == null) return;

    try {
      final followTopic = di.getIt<FollowTopic>();
      final unfollowTopic = di.getIt<UnfollowTopic>();

      if (_isFollowing) {
        await followTopic.call(FollowTopicParams(topicId: topicId));
      } else {
        await unfollowTopic.call(UnfollowTopicParams(topicId: topicId));
      }
    } catch (e) {
      // 如果失败，恢复状态
      setState(() {
        _isFollowing = !_isFollowing;
      });
    }
  }

  void _onRefresh() {
    _loadTopicDetail();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return Scaffold(
      body: _isLoading
          ? const LoadingWidget(message: '加载中...')
          : CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      _topicDetail?.name ?? '',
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
                    background: _topicDetail?.coverImage != null &&
                            _topicDetail!.coverImage!.isNotEmpty
                        ? Image.network(
                            _topicDetail!.coverImage!,
                            fit: BoxFit.cover,
                          )
                        : Container(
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
                          ),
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
                ),
                SliverToBoxAdapter(
                  child: _buildTopicInfo(context),
                ),
                SliverToBoxAdapter(
                  child: _buildTabBar(context),
                ),
                SliverFillRemaining(
                  child: _buildTabContent(context),
                ),
              ],
            ),
    );
  }

  Widget _buildTopicInfo(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    if (_topicDetail == null) return const SizedBox.shrink();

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
              if (_topicDetail!.isOfficial) ...[
                Icon(
                  PhosphorIcons.sealCheck(),
                  color: Colors.blue,
                  size: 16,
                ),
                const SizedBox(width: AppConstants.spacingXS),
              ],
              Expanded(
                child: Text(
                  _topicDetail!.description ?? '',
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
                label: '${_topicDetail!.followersCount}',
                sublabel: '关注',
              ),
              const SizedBox(width: AppConstants.spacingL),
              _buildStatItem(
                context,
                icon: PhosphorIcons.article(),
                label: '${_topicDetail!.postsCount}',
                sublabel: '帖子',
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _toggleFollow,
                icon: Icon(
                  _isFollowing
                      ? PhosphorIcons.userMinus()
                      : PhosphorIcons.userPlus(),
                  size: 16,
                ),
                label: Text(_isFollowing ? '已关注' : '关注'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isFollowing
                      ? AppColors.fillColor(brightness)
                      : (brightness == Brightness.light
                          ? Colors.black
                          : Colors.white),
                  foregroundColor: _isFollowing
                      ? labelColor
                      : (brightness == Brightness.light
                          ? Colors.white
                          : Colors.black),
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
    final theme = Theme.of(context);
    final brightness = theme.brightness;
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

  Widget _buildTabBar(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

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
            child: _buildTabItem(context, '帖子', 0),
          ),
          Expanded(
            child: _buildTabItem(context, '精选', 1),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String label, int index) {
    // TODO: 实现标签切换逻辑
    final labelColor = Theme.of(context).colorScheme.primary;
    final secondaryLabelColor = Theme.of(context).colorScheme.onSurface.withOpacity(0.6);
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: index == 0 ? labelColor : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: index == 0 ? labelColor : secondaryLabelColor,
          fontSize: AppConstants.fontSizeM,
          fontWeight: index == 0 ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    // TODO: 实现帖子列表内容
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.article(),
            size: 64,
            color: AppColors.secondaryLabelColor(Theme.of(context).brightness),
          ),
          const SizedBox(height: AppConstants.spacingM),
          Text(
            '暂无帖子',
            style: TextStyle(
              color: AppColors.labelColor(Theme.of(context).brightness),
              fontSize: AppConstants.fontSizeM,
            ),
          ),
        ],
      ),
    );
  }
}

class TopicDetail {
  final String id;
  final String name;
  final String slug;
  final String? description;
  final String? coverImage;
  final int followersCount;
  final int postsCount;
  final bool isOfficial;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  TopicDetail({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.coverImage,
    required this.followersCount,
    required this.postsCount,
    required this.isOfficial,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}
