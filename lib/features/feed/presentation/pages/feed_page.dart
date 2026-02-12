import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/empty_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/glass_app_bar.dart';
import '../../../../shared/widgets/feed_tab_bar.dart';
import '../../../discover/presentation/pages/search_page.dart';
import '../../../message/presentation/pages/message_page.dart';
import '../blocs/feed_bloc.dart';
import '../widgets/post_card.dart';

// 使用项目中的 ErrorWidget，避免与 Flutter 的 ErrorWidget 冲突
import '../../../../shared/widgets/empty_widget.dart' as shared;

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  late PageController _pageController;
  int _selectedCategoryIndex = 1;

  final List<String> _categoryTabs = ['关注', '推荐', '热门'];

  final Map<String, String> _categoryMapping = {
    '关注': 'following',
    '推荐': 'recommend',
    '热门': 'hot',
  };

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedCategoryIndex);
    context.read<FeedBloc>().add(FeedFetchRequested());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onCategoryChanged(int index) {
    if (_selectedCategoryIndex != index) {
      setState(() {
        _selectedCategoryIndex = index;
      });
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      final categoryKey = _categoryTabs[index];
      final categoryValue = _categoryMapping[categoryKey] ?? 'recommend';
      context
          .read<FeedBloc>()
          .add(FeedCategoryChanged(category: categoryValue));
    }
  }

  void _onPageChanged(int index) {
    if (_selectedCategoryIndex != index) {
      setState(() {
        _selectedCategoryIndex = index;
      });
      final categoryKey = _categoryTabs[index];
      final categoryValue = _categoryMapping[categoryKey] ?? 'recommend';
      context
          .read<FeedBloc>()
          .add(FeedCategoryChanged(category: categoryValue));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.brightness == Brightness.light
          ? const Color(0xFFFAFAFA)
          : AppColors.darkBackground,
      appBar: GlassAppBar(
        horizontalPadding: 8,
        leading: IconButton(
          icon: Icon(PhosphorIcons.bell()),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const MessagePage(initialTabIndex: 1),
              ),
            );
          },
        ),
        titleWidget: FeedTabBar(
          tabs: _categoryTabs,
          selectedIndex: _selectedCategoryIndex,
          onTabChanged: _onCategoryChanged,
        ),
        actions: [
          IconButton(
            icon: Icon(PhosphorIcons.magnifyingGlass()),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SearchPage()),
              );
            },
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: [
          _FeedTabContent(category: 'following'),
          _FeedTabContent(category: 'recommend'),
          _FeedTabContent(category: 'hot'),
        ],
      ),
    );
  }
}

/// 单个 Tab 的内容组件
class _FeedTabContent extends StatefulWidget {
  final String category;

  const _FeedTabContent({required this.category});

  @override
  State<_FeedTabContent> createState() => _FeedTabContentState();
}

class _FeedTabContentState extends State<_FeedTabContent>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  Completer<void>? _refreshCompleter;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<FeedBloc>().add(FeedLoadMoreRequested());
    }
  }

  Future<void> _onRefresh() async {
    _refreshCompleter = Completer<void>();
    context.read<FeedBloc>().add(FeedRefreshRequested());
    return _refreshCompleter!.future;
  }

  void _completeRefresh() {
    if (_refreshCompleter != null && !_refreshCompleter!.isCompleted) {
      _refreshCompleter!.complete();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<FeedBloc, FeedState>(
      listenWhen: (previous, current) {
        // 监听刷新完成状态：从 Refreshing 变为 Loaded 或 Error
        return (previous is FeedRefreshing &&
            (current is FeedLoaded || current is FeedError));
      },
      listener: (context, state) {
        _completeRefresh();
      },
      child: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          // 只显示当前分类的数据
          if (state.category != widget.category && state is! FeedInitial) {
            // 如果状态不是当前分类，显示加载中或保持之前的数据
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 100),
                  LoadingWidget(message: '加载中...'),
                ],
              ),
            );
          }

          if (state is FeedLoading) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 100),
                  LoadingWidget(message: '加载中...'),
                ],
              ),
            );
          }

          if (state is FeedError) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 100),
                  shared.ErrorWidget(
                    message: state.message,
                    onRetry: _onRefresh,
                  ),
                ],
              ),
            );
          }

          if (state is FeedLoaded || state is FeedRefreshing) {
            final posts = state is FeedLoaded
                ? state.posts
                : (state as FeedRefreshing).posts;
            final isLoadingMore = state is FeedLoaded && state.isLoadingMore;

            if (posts.isEmpty) {
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 100),
                    EmptyWidget(
                      message: '暂无内容',
                      subtitle: '快来发布第一条穿搭吧',
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: MasonryGridView.count(
                controller: _scrollController,
                crossAxisCount: 2,
                mainAxisSpacing: AppConstants.spacingXS,
                crossAxisSpacing: AppConstants.spacingXS,
                padding: const EdgeInsets.all(AppConstants.spacingXS),
                itemCount: posts.length + (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < posts.length) {
                    return PostCard(post: posts[index]);
                  }
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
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
