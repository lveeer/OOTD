import 'package:flutter/material.dart';

/// 首页分类 TabBar - 类似小红书的顶部导航
class FeedTabBar extends StatefulWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const FeedTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  State<FeedTabBar> createState() => _FeedTabBarState();
}

class _FeedTabBarState extends State<FeedTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: widget.tabs.length,
      vsync: this,
    );
    _updateTabController();
  }

  @override
  void didUpdateWidget(FeedTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _updateTabController();
    }
  }

  void _updateTabController() {
    if (_tabController.index != widget.selectedIndex) {
      _tabController.animateTo(widget.selectedIndex);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      color: theme.brightness == Brightness.light ? Colors.white : Colors.black,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        onTap: widget.onTabChanged,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(
            width: 3,
            color: isDark ? Colors.white : Colors.black,
          ),
          insets: const EdgeInsets.symmetric(horizontal: 16),
        ),
        dividerColor: Colors.transparent,
        labelColor: isDark ? Colors.white : Colors.black,
        unselectedLabelColor: const Color(0xFF8E8E93),
        labelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
        tabAlignment: TabAlignment.center,
        tabs: widget.tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final label = entry.value;
          return Tab(
            text: label,
          );
        }).toList(),
      ),
    );
  }
}

/// 首页分类枚举
enum FeedCategory {
  recommend('推荐'),
  following('关注'),
  hot('热门');

  final String label;
  const FeedCategory(this.label);

  static FeedCategory fromIndex(int index) {
    return FeedCategory.values[index];
  }
}