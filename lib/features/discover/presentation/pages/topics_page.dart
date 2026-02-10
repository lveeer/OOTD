import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/loading_widget.dart';

class TopicsPage extends StatefulWidget {
  const TopicsPage({super.key});

  @override
  State<TopicsPage> createState() => _TopicsPageState();
}

class _TopicsPageState extends State<TopicsPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onRefresh() {
    setState(() {
      _isLoading = true;
    });
    // TODO: 实现刷新逻辑
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return Scaffold(
      appBar: AppBar(
        title: const Text('话题'),
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(),
            color: labelColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: fillColor,
                borderRadius: BorderRadius.circular(AppConstants.radiusL),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: '搜索话题',
                  hintStyle: TextStyle(
                    color: secondaryLabelColor,
                    fontSize: AppConstants.fontSizeM,
                  ),
                  prefixIcon: Icon(
                    PhosphorIcons.magnifyingGlass(),
                    color: secondaryLabelColor,
                    size: 20,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            PhosphorIcons.x(),
                            color: secondaryLabelColor,
                            size: 18,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingM,
                    vertical: AppConstants.spacingS,
                  ),
                ),
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                ),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _onRefresh();
              },
              child: _isLoading
                  ? const LoadingWidget(message: '加载中...')
                  : _buildTopicList(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicList(BuildContext context) {
    // TODO: 实现真实的话题列表数据
    final topics = _getMockTopics();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingM),
      itemCount: topics.length,
      itemBuilder: (context, index) {
        return _buildTopicItem(context, topics[index]);
      },
    );
  }

  Widget _buildTopicItem(BuildContext context, TopicItem topic) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => TopicDetailPage(
              topicId: topic.id,
              topicName: topic.name,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        margin: const EdgeInsets.only(bottom: AppConstants.spacingS),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
          border: Border.all(
            color: AppColors.separatorColor(brightness),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                image: topic.coverImage != null
                    ? DecorationImage(
                        image: NetworkImage(topic.coverImage!),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: AppColors.separatorColor(brightness),
              ),
              child: topic.coverImage == null
                  ? Icon(
                      PhosphorIcons.hash(),
                      color: secondaryLabelColor,
                      size: 24,
                    )
                  : null,
            ),
            const SizedBox(width: AppConstants.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        topic.name,
                        style: TextStyle(
                          color: labelColor,
                          fontSize: AppConstants.fontSizeM,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (topic.isOfficial) ...[
                        const SizedBox(width: AppConstants.spacingXS),
                        Icon(
                          PhosphorIcons.sealCheck(),
                          color: Colors.blue,
                          size: 14,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppConstants.spacingXS),
                  if (topic.description != null)
                    Text(
                      topic.description!,
                      style: TextStyle(
                        color: secondaryLabelColor,
                        fontSize: AppConstants.fontSizeS,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: AppConstants.spacingXS),
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.users(),
                        color: secondaryLabelColor,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${topic.followersCount}人关注',
                        style: TextStyle(
                          color: secondaryLabelColor,
                          fontSize: AppConstants.fontSizeXS,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingM),
                      Icon(
                        PhosphorIcons.article(),
                        color: secondaryLabelColor,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${topic.postsCount}帖子',
                        style: TextStyle(
                          color: secondaryLabelColor,
                          fontSize: AppConstants.fontSizeXS,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TopicItem> _getMockTopics() {
    return [
      TopicItem(
        id: '1',
        name: '夏日穿搭',
        description: '分享你的夏日穿搭灵感',
        followersCount: 12580,
        postsCount: 8920,
        isOfficial: true,
        coverImage: null,
      ),
      TopicItem(
        id: '2',
        name: '简约风',
        description: '简约而不简单的时尚态度',
        followersCount: 9856,
        postsCount: 6542,
        isOfficial: false,
        coverImage: null,
      ),
      TopicItem(
        id: '3',
        name: '职场穿搭',
        description: '职场女性的优雅穿搭指南',
        followersCount: 7842,
        postsCount: 5231,
        isOfficial: true,
        coverImage: null,
      ),
      TopicItem(
        id: '4',
        name: '运动风',
        description: '舒适时尚的运动风格',
        followersCount: 6523,
        postsCount: 4128,
        isOfficial: false,
        coverImage: null,
      ),
      TopicItem(
        id: '5',
        name: '复古风',
        description: '经典复古的时尚回潮',
        followersCount: 5634,
        postsCount: 3876,
        isOfficial: false,
        coverImage: null,
      ),
    ];
  }
}

class TopicItem {
  final String id;
  final String name;
  final String? description;
  final int followersCount;
  final int postsCount;
  final bool isOfficial;
  final String? coverImage;

  TopicItem({
    required this.id,
    required this.name,
    this.description,
    required this.followersCount,
    required this.postsCount,
    required this.isOfficial,
    this.coverImage,
  });
}

class TopicDetailPage extends StatelessWidget {
  final String topicId;
  final String topicName;

  const TopicDetailPage({
    super.key,
    required this.topicId,
    required this.topicName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Scaffold(
      appBar: AppBar(
        title: Text(topicName),
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(),
            color: labelColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.hash(),
              size: 64,
              color: secondaryLabelColor,
            ),
            const SizedBox(height: AppConstants.spacingL),
            Text(
              topicName,
              style: TextStyle(
                fontSize: AppConstants.fontSizeXL,
                fontWeight: FontWeight.w600,
                color: labelColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingS),
            Text(
              '话题详情页功能开发中',
              style: TextStyle(
                fontSize: AppConstants.fontSizeM,
                color: secondaryLabelColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}