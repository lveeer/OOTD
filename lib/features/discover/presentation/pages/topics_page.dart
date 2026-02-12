import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../blocs/discover_bloc.dart';
import '../../domain/entities/topic_entity.dart';

class TopicsPage extends StatelessWidget {
  const TopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<DiscoverBloc>()
        ..add(DiscoverFetchRequested()),
      child: const _TopicsPageContent(),
    );
  }
}

class _TopicsPageContent extends StatefulWidget {
  const _TopicsPageContent();

  @override
  State<_TopicsPageContent> createState() => _TopicsPageContentState();
}

class _TopicsPageContentState extends State<_TopicsPageContent> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onRefresh(BuildContext context) {
    context.read<DiscoverBloc>().add(DiscoverRefreshRequested());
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
            child: BlocBuilder<DiscoverBloc, DiscoverState>(
              builder: (context, state) {
                return RefreshIndicator(
                  onRefresh: () async {
                    _onRefresh(context);
                  },
                  child: _buildContent(context, state),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, DiscoverState state) {
    if (state is DiscoverInitial || state is DiscoverLoading) {
      return const LoadingWidget(message: '加载中...');
    } else if (state is DiscoverLoaded || state is DiscoverRefreshing) {
      final topics = state is DiscoverLoaded ? state.topics : (state as DiscoverRefreshing).topics;
      return _buildTopicList(context, topics);
    } else if (state is DiscoverError) {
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
              onPressed: () => _onRefresh(context),
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildTopicList(BuildContext context, List<TopicEntity> topics) {
    if (topics.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.hash(),
              size: 48,
              color: AppColors.grey400,
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              '暂无话题',
              style: TextStyle(
                fontSize: AppConstants.fontSizeM,
                color: AppColors.grey600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingM),
      itemCount: topics.length,
      itemBuilder: (context, index) {
        return _buildTopicItem(context, topics[index]);
      },
    );
  }

  Widget _buildTopicItem(BuildContext context, TopicEntity topic) {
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
                                                          image: topic.coverImage != null && topic.coverImage!.isNotEmpty
                                                              ? DecorationImage(
                                                                  image: NetworkImage(topic.coverImage!),
                                                                  fit: BoxFit.cover,
                                                                )
                                                              : null,
                                                          color: AppColors.separatorColor(brightness),
                                                        ),
                                                        child: topic.coverImage == null || topic.coverImage!.isEmpty
                                                            ? Icon(
                                                                PhosphorIcons.hash(),
                                                                color: secondaryLabelColor,
                                                                size: 24,
                                                              )
                                                            : null,                          ),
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
                                    if (topic.isHot) ...[
                                      const SizedBox(width: AppConstants.spacingXS),
                                      Icon(
                                        PhosphorIcons.fire(),
                                        color: Colors.orange,
                                        size: 14,
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: AppConstants.spacingXS),
                                Row(
                                  children: [
                                    Icon(
                                      PhosphorIcons.article(),
                                      color: secondaryLabelColor,
                                      size: 12,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${topic.postCount}帖子',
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
                      ),      ),
    );
  }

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