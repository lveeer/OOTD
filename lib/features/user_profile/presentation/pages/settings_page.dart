import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../../../../shared/widgets/glass_dialog.dart';
import '../../../auth/presentation/blocs/auth_bloc.dart';
import '../blocs/settings_bloc.dart';
import 'privacy_settings_page.dart';
import 'notification_settings_page.dart';
import 'theme_settings_page.dart';
import 'language_settings_page.dart';
import 'account_security_page.dart';
import 'about_page.dart';
import 'admin_users_page.dart';

/// 设置页面
/// 极简白灰风格，包含账号设置、隐私设置、通知设置和退出登录
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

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
          '设置',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingM),
        children: [
          // 账号设置
          _buildSectionHeader(context, '账号设置'),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.user(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('账号与安全'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AccountSecurityPage(),
                ),
              );
            },
          ),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.usersThree(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('用户管理'),
            subtitle: Text('管理平台用户（仅管理员）'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdminUsersPage(),
                ),
              );
            },
          ),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.shieldCheck(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('隐私设置'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const PrivacySettingsPage(),
                ),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 通知设置
          _buildSectionHeader(context, '通知设置'),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.bell(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('推送通知'),
            subtitle: Text('接收点赞、评论等通知'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const NotificationSettingsPage(),
                ),
              );
            },
          ),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.envelope(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('私信通知'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const NotificationSettingsPage(),
                ),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 通用设置
          _buildSectionHeader(context, '通用'),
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
            title: Text('深色模式'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ThemeSettingsPage(),
                ),
              );
            },
          ),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.globe(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('语言'),
            subtitle: Text('简体中文'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const LanguageSettingsPage(),
                ),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 关于
          _buildSectionHeader(context, '关于'),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.info(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('关于我们'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AboutPage(),
                ),
              );
            },
          ),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.star(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: Text('给我们评分'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: secondaryLabelColor,
              size: 18,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('评分功能开发中')),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 退出登录
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppConstants.spacingL),
            child: GlassCard(
              padding: EdgeInsets.zero,
              onTap: () => _showLogoutDialog(context),
              child: Container(
                height: 48,
                alignment: Alignment.center,
                child: Text(
                  '退出登录',
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: AppConstants.fontSizeM,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spacingXL),

          // 版本信息
          Center(
            child: Text(
              '版本 ${AppConstants.appVersion}',
              style: TextStyle(
                color: secondaryLabelColor,
                fontSize: AppConstants.fontSizeS,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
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

  /// 显示退出登录确认对话框
  Future<void> _showLogoutDialog(BuildContext context) async {
    final result = await GlassDialog.showConfirmDialog(
      context,
      title: '退出登录',
      message: '确定要退出当前账号吗？',
      confirmText: '退出',
      cancelText: '取消',
    );

    if (result == true && context.mounted) {
      // 触发退出登录事件
      context.read<AuthBloc>().add(LogoutRequested());
    }
  }
}
