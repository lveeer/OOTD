import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../blocs/settings_bloc.dart';

/// 通知设置页面
class NotificationSettingsPage extends StatelessWidget {
  const NotificationSettingsPage({super.key});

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
          '推送通知',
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
              // 总开关
              GlassCard(
                margin: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                  vertical: AppConstants.spacingS,
                ),
                padding: const EdgeInsets.all(AppConstants.spacingM),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: state.pushNotificationsEnabled
                            ? AppColors.accent.withOpacity(0.1)
                            : AppColors.fillColor(brightness),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        state.pushNotificationsEnabled
                            ? PhosphorIcons.bell(PhosphorIconsStyle.fill)
                            : PhosphorIcons.bellSlash(),
                        color: state.pushNotificationsEnabled
                            ? AppColors.accent
                            : AppColors.secondaryLabelColor(brightness),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingM),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '接收推送通知',
                            style: TextStyle(
                              color: labelColor,
                              fontSize: AppConstants.fontSizeM,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '开启后，你将收到各类通知提醒',
                            style: TextStyle(
                              color: AppColors.secondaryLabelColor(brightness),
                              fontSize: AppConstants.fontSizeS,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: state.pushNotificationsEnabled,
                      onChanged: (value) {
                        context.read<SettingsBloc>().add(PushNotificationToggled(value));
                      },
                      activeColor: AppColors.accent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 通知类型设置
              _buildSectionHeader(context, '通知类型'),
              Opacity(
                opacity: state.pushNotificationsEnabled ? 1.0 : 0.5,
                child: _buildSwitchTile(
                  context,
                  icon: PhosphorIcons.chatCircle(),
                  title: '私信消息',
                  subtitle: '收到新私信时通知我',
                  value: state.messageNotificationsEnabled,
                  enabled: state.pushNotificationsEnabled,
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(MessageNotificationToggled(value));
                  },
                ),
              ),
              Opacity(
                opacity: state.pushNotificationsEnabled ? 1.0 : 0.5,
                child: _buildSwitchTile(
                  context,
                  icon: PhosphorIcons.heart(),
                  title: '点赞',
                  subtitle: '有人点赞我的内容时通知我',
                  value: state.likeNotificationsEnabled,
                  enabled: state.pushNotificationsEnabled,
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(LikeNotificationToggled(value));
                  },
                ),
              ),
              Opacity(
                opacity: state.pushNotificationsEnabled ? 1.0 : 0.5,
                child: _buildSwitchTile(
                  context,
                  icon: PhosphorIcons.chat(),
                  title: '评论',
                  subtitle: '有人评论我的内容时通知我',
                  value: state.commentNotificationsEnabled,
                  enabled: state.pushNotificationsEnabled,
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(CommentNotificationToggled(value));
                  },
                ),
              ),
              Opacity(
                opacity: state.pushNotificationsEnabled ? 1.0 : 0.5,
                child: _buildSwitchTile(
                  context,
                  icon: PhosphorIcons.userPlus(),
                  title: '关注',
                  subtitle: '有新粉丝关注时通知我',
                  value: state.followNotificationsEnabled,
                  enabled: state.pushNotificationsEnabled,
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(FollowNotificationToggled(value));
                  },
                ),
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 免打扰设置
              _buildSectionHeader(context, '免打扰'),
              GlassListTile(
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.fillColor(brightness),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    PhosphorIcons.moon(),
                    color: labelColor,
                    size: 18,
                  ),
                ),
                title: const Text('夜间免打扰'),
                subtitle: const Text('22:00 - 08:00 期间静音'),
                trailing: Icon(
                  PhosphorIcons.caretRight(),
                  color: AppColors.secondaryLabelColor(brightness),
                  size: 18,
                ),
                onTap: () {
                  // TODO: 跳转到免打扰设置页面
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('免打扰设置功能开发中')),
                  );
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 提示信息
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                ),
                child: Text(
                  '如果关闭推送通知，你可能会错过重要的消息和互动提醒。你也可以在手机系统设置中管理通知权限。',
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

  Widget _buildSwitchTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required bool enabled,
    required ValueChanged<bool> onChanged,
  }) {
    final brightness = Theme.of(context).brightness;
    final labelColor = AppColors.labelColor(brightness);

    return GlassListTile(
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.fillColor(brightness),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: labelColor,
          size: 18,
        ),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: enabled ? onChanged : null,
        activeColor: AppColors.accent,
      ),
    );
  }
}
