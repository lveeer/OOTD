import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../blocs/post_editor_bloc.dart';

class TopicSelector extends StatefulWidget {
  const TopicSelector({super.key});

  @override
  State<TopicSelector> createState() => _TopicSelectorState();
}

class _TopicSelectorState extends State<TopicSelector> {
  final List<String> _availableTopics = [
    'OOTD',
    '今日穿搭',
    '时尚',
    '潮流',
    '日常',
    '通勤',
    '约会',
    '度假',
    '运动',
    '休闲',
  ];

  void _toggleTopic(String topic, List<String> selectedTopics) {
    final newTopics = List<String>.from(selectedTopics);
    if (newTopics.contains(topic)) {
      newTopics.remove(topic);
    } else if (newTopics.length < 5) {
      newTopics.add(topic);
    }
    context.read<PostEditorBloc>().add(UpdateTopics(newTopics));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostEditorBloc, PostEditorState>(
      builder: (context, state) {
        if (state is! PostEditorLoaded) return const SizedBox.shrink();
        final selectedTopics = state.topics;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '添加话题',
              style: TextStyle(
                fontSize: AppConstants.fontSizeL,
                fontWeight: FontWeight.w600,
                color: AppColors.labelColor(Theme.of(context).brightness),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableTopics.map((topic) {
                final isSelected = selectedTopics.contains(topic);
                return _buildTopicChip(topic, isSelected, selectedTopics);
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTopicChip(String topic, bool isSelected, List<String> selectedTopics) {
    return GestureDetector(
      onTap: () => _toggleTopic(topic, selectedTopics),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accent
              : AppColors.fillColor(Theme.of(context).brightness),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.accent
                : AppColors.separatorColor(Theme.of(context).brightness),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '#$topic',
              style: TextStyle(
                fontSize: AppConstants.fontSizeS,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? Colors.white
                    : AppColors.labelColor(Theme.of(context).brightness),
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Icon(
                PhosphorIcons.x(),
                size: 12,
                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
