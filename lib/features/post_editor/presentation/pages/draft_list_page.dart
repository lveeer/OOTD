import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/models/draft_models.dart';
import '../blocs/draft_list_bloc.dart';
import '../pages/post_editor_page.dart';

class DraftListPage extends StatelessWidget {
  const DraftListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DraftListBloc(
        context.read(),
      )..add(const LoadDrafts()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('草稿箱'),
        ),
        body: BlocConsumer<DraftListBloc, DraftListState>(
          listener: (context, state) {
            if (state is DraftListError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state is DraftListLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DraftListLoaded) {
              if (state.drafts.isEmpty) {
                return _buildEmptyState(context);
              }
              return _buildDraftList(context, state);
            }

            return _buildEmptyState(context);
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.fileText(),
            size: 64,
            color: AppColors.secondaryLabelColor(Theme.of(context).brightness),
          ),
          const SizedBox(height: 16),
          Text(
            '暂无草稿',
            style: TextStyle(
              fontSize: AppConstants.fontSizeL,
              color: AppColors.secondaryLabelColor(Theme.of(context).brightness),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '保存的草稿会显示在这里',
            style: TextStyle(
              fontSize: AppConstants.fontSizeM,
              color: AppColors.tertiaryLabelColor(Theme.of(context).brightness),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraftList(BuildContext context, DraftListLoaded state) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DraftListBloc>().add(const RefreshDrafts());
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: state.drafts.length,
        itemBuilder: (context, index) {
          return _buildDraftItem(context, state.drafts[index]);
        },
      ),
    );
  }

  Widget _buildDraftItem(BuildContext context, Draft draft) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.secondaryBackgroundColor(Theme.of(context).brightness),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: InkWell(
        onTap: () => _openDraft(context, draft),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDraftThumbnail(draft),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      draft.content?.isNotEmpty == true
                          ? draft.content!
                          : '无内容',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        fontWeight: FontWeight.w500,
                        color: AppColors.labelColor(Theme.of(context).brightness),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          PhosphorIcons.image(),
                          size: 14,
                          color: AppColors.secondaryLabelColor(
                              Theme.of(context).brightness),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${draft.images.length} 张图片',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: AppColors.secondaryLabelColor(
                                Theme.of(context).brightness),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          PhosphorIcons.clock(),
                          size: 14,
                          color: AppColors.secondaryLabelColor(
                              Theme.of(context).brightness),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(draft.updatedAt),
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: AppColors.secondaryLabelColor(
                                Theme.of(context).brightness),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _buildDeleteButton(context, draft),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDraftThumbnail(Draft draft) {
    if (draft.images.isEmpty) {
      return Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: AppColors.fillColor(Brightness.light),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          PhosphorIcons.image(),
          color: AppColors.secondaryLabelColor(Brightness.light),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        draft.images.first,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 60,
            height: 60,
            color: AppColors.fillColor(Brightness.light),
            child: Icon(
              PhosphorIcons.image(),
              color: AppColors.secondaryLabelColor(Brightness.light),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context, Draft draft) {
    return IconButton(
      icon: Icon(
        PhosphorIcons.trash(),
        color: AppColors.error,
        size: 20,
      ),
      onPressed: () => _confirmDelete(context, draft),
    );
  }

  void _openDraft(BuildContext context, Draft draft) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PostEditorPage(),
        settings: RouteSettings(arguments: {'draftId': draft.id}),
      ),
    );
  }

  void _confirmDelete(BuildContext context, Draft draft) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('删除草稿'),
        content: const Text('确定要删除这个草稿吗？'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<DraftListBloc>().add(DeleteDraft(draft.id));
            },
            child: Text(
              '删除',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final diff = now.difference(date);

      if (diff.inDays == 0) {
        if (diff.inHours == 0) {
          if (diff.inMinutes == 0) {
            return '刚刚';
          }
          return '${diff.inMinutes} 分钟前';
        }
        return '${diff.inHours} 小时前';
      } else if (diff.inDays < 7) {
        return '${diff.inDays} 天前';
      } else {
        return DateFormat('MM-dd HH:mm').format(date);
      }
    } catch (e) {
      return dateStr;
    }
  }
}
