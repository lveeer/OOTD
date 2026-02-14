import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/theme/app_colors.dart';
import '../../../../features/post_detail/presentation/blocs/post_detail_bloc.dart';
import '../../../../features/post_detail/presentation/pages/post_detail_page.dart';
import '../../../../shared/services/browse_history_service.dart';

/// 浏览历史页面
class BrowseHistoryPage extends StatefulWidget {
  const BrowseHistoryPage({super.key});

  @override
  State<BrowseHistoryPage> createState() => _BrowseHistoryPageState();
}

class _BrowseHistoryPageState extends State<BrowseHistoryPage> {
  final BrowseHistoryService _historyService = BrowseHistoryService.instance;
  List<BrowseHistoryItem> _historyItems = [];
  bool _isLoading = true;
  bool _isEditMode = false;
  final Set<int> _selectedItems = {};

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() {
      _isLoading = true;
    });

    final items = await _historyService.getHistory();
    
    setState(() {
      _historyItems = items;
      _isLoading = false;
    });
  }

  Future<void> _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('清空历史'),
        content: const Text('确定要清空所有浏览历史吗？此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('确定', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _historyService.clearHistory();
      setState(() {
        _historyItems = [];
        _isEditMode = false;
        _selectedItems.clear();
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('已清空浏览历史')),
        );
      }
    }
  }

  Future<void> _deleteSelected() async {
    for (final postId in _selectedItems) {
      await _historyService.removeHistory(postId);
    }
    setState(() {
      _historyItems.removeWhere((item) => _selectedItems.contains(item.postId));
      _selectedItems.clear();
      _isEditMode = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('已删除选中记录')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final bgColor = AppColors.backgroundColor(brightness);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIcons.caretLeft(), color: labelColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '浏览历史',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          if (_historyItems.isNotEmpty) ...[
            if (_isEditMode) ...[
              TextButton(
                onPressed: _selectedItems.isEmpty ? null : _deleteSelected,
                child: Text(
                  '删除(${_selectedItems.length})',
                  style: TextStyle(
                    color: _selectedItems.isEmpty ? AppColors.grey400 : Colors.red,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _isEditMode = false;
                    _selectedItems.clear();
                  });
                },
                child: Text('取消', style: TextStyle(color: secondaryLabelColor)),
              ),
            ] else ...[
              TextButton(
                onPressed: () {
                  setState(() {
                    _isEditMode = true;
                  });
                },
                child: Text('编辑', style: TextStyle(color: secondaryLabelColor)),
              ),
              TextButton(
                onPressed: _clearHistory,
                child: const Text('清空', style: TextStyle(color: Colors.red)),
              ),
            ],
          ],
        ],
      ),
      body: _buildBody(brightness, labelColor, secondaryLabelColor),
    );
  }

  Widget _buildBody(Brightness brightness, Color labelColor, Color secondaryLabelColor) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_historyItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.clockCounterClockwise(),
              size: 80,
              color: AppColors.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '暂无浏览历史',
              style: TextStyle(
                color: secondaryLabelColor,
                fontSize: AppConstants.fontSizeM,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '浏览过的帖子将显示在这里',
              style: TextStyle(
                color: AppColors.grey400,
                fontSize: AppConstants.fontSizeS,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadHistory,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        itemCount: _historyItems.length,
        itemBuilder: (context, index) {
          final item = _historyItems[index];
          return _buildHistoryItem(item, brightness, labelColor, secondaryLabelColor);
        },
      ),
    );
  }

  Widget _buildHistoryItem(
    BrowseHistoryItem item,
    Brightness brightness,
    Color labelColor,
    Color secondaryLabelColor,
  ) {
    final cardColor = AppColors.glassColor(brightness);
    final borderColor = AppColors.separatorColor(brightness);
    final isSelected = _selectedItems.contains(item.postId);

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(
          color: isSelected ? Colors.blue : borderColor,
          width: isSelected ? 2 : 0.5,
        ),
      ),
      child: InkWell(
        onTap: () {
          if (_isEditMode) {
            setState(() {
              if (isSelected) {
                _selectedItems.remove(item.postId);
              } else {
                _selectedItems.add(item.postId);
              }
            });
          } else {
            _navigateToPostDetail(item);
          }
        },
        onLongPress: () {
          if (!_isEditMode) {
            setState(() {
              _isEditMode = true;
              _selectedItems.add(item.postId);
            });
          }
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Row(
            children: [
              // 选择框（编辑模式）
              if (_isEditMode) ...[
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(right: AppConstants.spacingM),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.blue : AppColors.grey400,
                      width: 2,
                    ),
                    color: isSelected ? Colors.blue : null,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              ],
              // 封面图
              ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
                child: item.coverImage != null
                    ? CachedNetworkImage(
                        imageUrl: item.coverImage!,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          width: 64,
                          height: 64,
                          color: AppColors.grey200,
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: 64,
                          height: 64,
                          color: AppColors.grey200,
                          child: Icon(PhosphorIcons.image(), color: AppColors.grey400, size: 24),
                        ),
                      )
                    : Container(
                        width: 64,
                        height: 64,
                        color: AppColors.grey200,
                        child: Icon(PhosphorIcons.image(), color: AppColors.grey400, size: 24),
                      ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              // 内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.content != null && item.content!.isNotEmpty)
                      Text(
                        item.content!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeM,
                          color: labelColor,
                        ),
                      )
                    else
                      Text(
                        '无内容',
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeM,
                          color: secondaryLabelColor,
                        ),
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(PhosphorIcons.heart(), size: 14, color: AppColors.grey400),
                        const SizedBox(width: 4),
                        Text(
                          '${item.likeCount ?? 0}',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: AppColors.grey400,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(PhosphorIcons.chatCircle(), size: 14, color: AppColors.grey400),
                        const SizedBox(width: 4),
                        Text(
                          '${item.commentCount ?? 0}',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: AppColors.grey400,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          _formatTime(item.viewedAt),
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: AppColors.grey400,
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
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    
    if (diff.inMinutes < 1) {
      return '刚刚';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes}分钟前';
    } else if (diff.inDays < 1) {
      return '${diff.inHours}小时前';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}天前';
    } else {
      return '${time.month}/${time.day}';
    }
  }

  void _navigateToPostDetail(BrowseHistoryItem item) {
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
          child: PostDetailPage(postId: item.postId.toString()),
        ),
      ),
    );
  }
}