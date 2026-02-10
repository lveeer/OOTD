import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_bloc.dart';
import '../../../../shared/widgets/glass_card.dart';

/// 深色模式设置页面
class ThemeSettingsPage extends StatelessWidget {
  const ThemeSettingsPage({super.key});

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
          '深色模式',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
            children: [
              // 主题选项
              _buildThemeOption(
                context,
                icon: PhosphorIcons.sun(),
                title: '浅色',
                subtitle: '始终使用浅色主题',
                isSelected: state.themeMode == ThemeMode.light,
                onTap: () {
                  context.read<ThemeBloc>().add(const ThemeModeChanged(ThemeMode.light));
                },
              ),
              _buildThemeOption(
                context,
                icon: PhosphorIcons.moon(),
                title: '深色',
                subtitle: '始终使用深色主题',
                isSelected: state.themeMode == ThemeMode.dark,
                onTap: () {
                  context.read<ThemeBloc>().add(const ThemeModeChanged(ThemeMode.dark));
                },
              ),
              _buildThemeOption(
                context,
                icon: PhosphorIcons.deviceMobile(),
                title: '跟随系统',
                subtitle: '根据系统设置自动切换',
                isSelected: state.themeMode == ThemeMode.system,
                onTap: () {
                  context.read<ThemeBloc>().add(const ThemeModeChanged(ThemeMode.system));
                },
              ),

              const SizedBox(height: AppConstants.spacingXL),

              // 预览区域
              _buildSectionHeader(context, '预览'),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                ),
                child: GlassCard(
                  padding: const EdgeInsets.all(AppConstants.spacingL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '主题预览',
                        style: TextStyle(
                          color: labelColor,
                          fontSize: AppConstants.fontSizeM,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingM),
                      Container(
                        padding: const EdgeInsets.all(AppConstants.spacingM),
                        decoration: BoxDecoration(
                          color: AppColors.fillColor(brightness),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.accent.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                PhosphorIcons.palette(),
                                color: AppColors.accent,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppConstants.spacingM),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '示例卡片',
                                    style: TextStyle(
                                      color: labelColor,
                                      fontSize: AppConstants.fontSizeM,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '这是当前主题的预览效果',
                                    style: TextStyle(
                                      color: AppColors.secondaryLabelColor(brightness),
                                      fontSize: AppConstants.fontSizeS,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
                  '选择你喜欢的主题模式。深色模式在低光环境下更舒适，也可以帮助节省电量。',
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

  Widget _buildThemeOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final brightness = Theme.of(context).brightness;
    final labelColor = AppColors.labelColor(brightness);

    return GlassListTile(
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accent.withOpacity(0.1)
              : AppColors.fillColor(brightness),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppColors.accent : labelColor,
          size: 18,
        ),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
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
