import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../post_detail/presentation/pages/post_detail_page.dart';
import '../../../user_profile/presentation/pages/user_detail_page.dart';
import '../../../product_detail/presentation/pages/product_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  int _currentTab = 0;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearch() {
    if (_searchController.text.isNotEmpty) {
      setState(() {
        _isSearching = true;
      });
      // TODO: 实现搜索逻辑
    }
  }

  void _onClear() {
    _searchController.clear();
    setState(() {
      _isSearching = false;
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
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(),
            color: labelColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Container(
          height: 36,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
          ),
          child: TextField(
            controller: _searchController,
            focusNode: _focusNode,
            onSubmitted: (_) => _onSearch(),
            decoration: InputDecoration(
              hintText: '搜索穿搭、话题、用户、商品',
              hintStyle: TextStyle(
                color: secondaryLabelColor,
                fontSize: AppConstants.fontSizeS,
              ),
              prefixIcon: Icon(
                PhosphorIcons.magnifyingGlass(),
                color: secondaryLabelColor,
                size: 18,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(
                        PhosphorIcons.x(),
                        color: secondaryLabelColor,
                        size: 16,
                      ),
                      onPressed: _onClear,
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingS,
                vertical: AppConstants.spacingXS,
              ),
            ),
            style: TextStyle(
              color: labelColor,
              fontSize: AppConstants.fontSizeS,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _onSearch,
            child: Text(
              '搜索',
              style: TextStyle(
                color: labelColor,
                fontSize: AppConstants.fontSizeM,
              ),
            ),
          ),
        ],
      ),
      body: _isSearching ? _buildSearchResults(context) : _buildSearchHistory(context),
    );
  }

  Widget _buildSearchHistory(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '搜索历史',
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextButton(
                onPressed: () {
                  // TODO: 清空搜索历史
                },
                child: Text(
                  '清空',
                  style: TextStyle(
                    color: secondaryLabelColor,
                    fontSize: AppConstants.fontSizeS,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingM),
            children: [
              _buildHistoryItem(context, '夏季穿搭'),
              _buildHistoryItem(context, '简约风'),
              _buildHistoryItem(context, '连衣裙'),
              _buildHistoryItem(context, '运动鞋'),
              _buildHistoryItem(context, '配饰'),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '热门搜索',
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppConstants.spacingM),
              Wrap(
                spacing: AppConstants.spacingS,
                runSpacing: AppConstants.spacingS,
                children: [
                  _buildHotKeyword(context, 'OOTD'),
                  _buildHotKeyword(context, '夏日穿搭'),
                  _buildHotKeyword(context, '显瘦穿搭'),
                  _buildHotKeyword(context, '职场穿搭'),
                  _buildHotKeyword(context, '约会穿搭'),
                  _buildHotKeyword(context, '运动风'),
                  _buildHotKeyword(context, '复古风'),
                  _buildHotKeyword(context, '极简风'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryItem(BuildContext context, String keyword) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return InkWell(
      onTap: () {
        _searchController.text = keyword;
        _onSearch();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppConstants.spacingM,
          horizontal: AppConstants.spacingS,
        ),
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
            Icon(
              PhosphorIcons.clock(),
              color: secondaryLabelColor,
              size: 16,
            ),
            const SizedBox(width: AppConstants.spacingM),
            Expanded(
              child: Text(
                keyword,
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                ),
              ),
            ),
            Icon(
              PhosphorIcons.x(),
              color: secondaryLabelColor,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotKeyword(BuildContext context, String keyword) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return InkWell(
      onTap: () {
        _searchController.text = keyword;
        _onSearch();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingM,
          vertical: AppConstants.spacingS,
        ),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
        ),
        child: Text(
          keyword,
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeS,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingM,
            vertical: AppConstants.spacingS,
          ),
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
              _buildTabItem(context, '全部', 0),
              _buildTabItem(context, '帖子', 1),
              _buildTabItem(context, '用户', 2),
              _buildTabItem(context, '商品', 3),
            ],
          ),
        ),
        Expanded(
          child: _buildTabContent(context),
        ),
      ],
    );
  }

  Widget _buildTabItem(BuildContext context, String label, int index) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final isSelected = _currentTab == index;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _currentTab = index;
          });
        },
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
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    // TODO: 根据当前标签页显示不同的搜索结果
    return Center(
      child: Text(
        '搜索结果: ${_searchController.text}',
        style: TextStyle(
          color: AppColors.labelColor(Theme.of(context).brightness),
          fontSize: AppConstants.fontSizeM,
        ),
      ),
    );
  }
}