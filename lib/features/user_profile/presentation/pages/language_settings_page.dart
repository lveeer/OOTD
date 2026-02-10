import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../blocs/settings_bloc.dart';

/// 语言设置页面
class LanguageSettingsPage extends StatelessWidget {
  const LanguageSettingsPage({super.key});

  static const Map<String, String> languages = {
    'zh_CN': '简体中文',
    'zh_TW': '繁體中文',
    'en_US': 'English',
    'ja_JP': '日本語',
    'ko_KR': '한국어',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor(brightness),
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor(brightness),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.caretLeft(),
            color: labelColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '语言',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
            children: [
              // 语言选项
              _buildSectionHeader(context, '选择语言'),
              ...languages.entries.map((entry) {
                final isSelected = state.language == entry.key;
                return _buildLanguageOption(
                  context,
                  languageCode: entry.key,
                  displayName: entry.value,
                  isSelected: isSelected,
                  onTap: () {
                    context.read<SettingsBloc>().add(LanguageChanged(entry.key));
                  },
                );
              }).toList(),

              const SizedBox(height: AppConstants.spacingL),

              // 提示信息
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                ),
                child: GlassCard(
                  padding: const EdgeInsets.all(AppConstants.spacingM),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.fillColor(brightness),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          PhosphorIcons.info(),
                          color: AppColors.secondaryLabelColor(brightness),
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingM),
                      Expanded(
                        child: Text(
                          '更改语言需要重启应用才能完全生效',
                          style: TextStyle(
                            color: AppColors.secondaryLabelColor(brightness),
                            fontSize: AppConstants.fontSizeS,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 说明文字
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                ),
                child: Text(
                  '选择你偏好的语言设置。部分翻译可能仍需完善，我们正在持续优化多语言支持。',
                  style: TextStyle(
                    color: AppColors.secondaryLabelColor(brightness),
                    fontSize: AppConstants.fontSizeS,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final brightness = Theme.of(context).brightness;
    final labelColor = AppColors.labelColor(brightness);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.spacingL,
        AppConstants.spacingL,
        AppConstants.spacingL,
        AppConstants.spacingS,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: labelColor,
          fontSize: AppConstants.fontSizeS,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, {
    required String languageCode,
    required String displayName,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final brightness = Theme.of(context).brightness;
    final labelColor = AppColors.labelColor(brightness);

    return GlassListTile(
      title: Text(displayName),
      subtitle: Text(languageCode),
      trailing: isSelected
          ? Icon(
              PhosphorIcons.check(),
              color: AppColors.accent,
              size: 20,
            )
          : null,
      onTap: onTap,
    );
  }
}