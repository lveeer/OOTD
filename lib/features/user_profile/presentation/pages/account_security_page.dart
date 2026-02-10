import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../../../../shared/widgets/glass_dialog.dart';

/// 账号与安全页面
class AccountSecurityPage extends StatelessWidget {
  const AccountSecurityPage({super.key});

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
          '账号与安全',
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
          // 账号信息
          _buildSectionHeader(context, '账号信息'),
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
            title: const Text('用户名'),
            subtitle: const Text('修改你的用户名'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              _showEditUsernameDialog(context);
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
                PhosphorIcons.identificationCard(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: const Text('实名认证'),
            subtitle: const Text('完善身份信息，提升账号安全'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到实名认证页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('实名认证功能开发中')),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 登录与验证
          _buildSectionHeader(context, '登录与验证'),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.phone(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: const Text('手机号'),
            subtitle: const Text('修改绑定手机号'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到修改手机号页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('修改手机号功能开发中')),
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
            title: const Text('邮箱'),
            subtitle: const Text('绑定邮箱用于找回账号'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到绑定邮箱页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('绑定邮箱功能开发中')),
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
                PhosphorIcons.lockKey(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: const Text('修改密码'),
            subtitle: const Text('定期更换密码保护账号安全'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到修改密码页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('修改密码功能开发中')),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 安全设置
          _buildSectionHeader(context, '安全设置'),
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
            title: const Text('双重验证'),
            subtitle: const Text('开启后登录需要额外验证'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到双重验证页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('双重验证功能开发中')),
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
                PhosphorIcons.devices(),
                color: labelColor,
                size: 18,
              ),
            ),
            title: const Text('已登录设备'),
            subtitle: const Text('查看和管理已登录的设备'),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.secondaryLabelColor(brightness),
              size: 18,
            ),
            onTap: () {
              // TODO: 跳转到已登录设备页面
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('已登录设备管理功能开发中')),
              );
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 危险操作
          _buildSectionHeader(context, '危险操作'),
          GlassListTile(
            leading: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                PhosphorIcons.userMinus(),
                color: AppColors.error,
                size: 18,
              ),
            ),
            title: Text(
              '注销账号',
              style: TextStyle(
                color: AppColors.error,
              ),
            ),
            subtitle: Text(
              '注销后将无法恢复',
              style: TextStyle(
                color: AppColors.secondaryLabelColor(brightness),
              ),
            ),
            trailing: Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.error,
              size: 18,
            ),
            onTap: () {
              _showDeleteAccountDialog(context);
            },
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 提示信息
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingL,
            ),
            child: Text(
              '请妥善保管你的账号信息。不要向任何人透露你的密码、验证码等敏感信息。',
              style: TextStyle(
                color: AppColors.secondaryLabelColor(brightness),
                fontSize: AppConstants.fontSizeS,
              ),
            ),
          ),
        ],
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

  /// 显示修改用户名对话框
  Future<void> _showEditUsernameDialog(BuildContext context) async {
    final controller = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => GlassDialog(
        title: '修改用户名',
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '用户名只能包含字母、数字和下划线',
              style: TextStyle(
                fontSize: AppConstants.fontSizeS,
                color: AppColors.secondaryLabelColor(Theme.of(context).brightness),
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            TextField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: '输入新用户名',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('确认'),
          ),
        ],
      ),
    );

    controller.dispose();

    if (result == true && context.mounted) {
      // 这里应该有 controller.text 的值，但我们已经在 dispose 前关闭了对话框
      // 所以需要另一种方式保存输入值
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('用户名修改功能需要实现')),
      );
    }
  }

  /// 显示注销账号确认对话框
  Future<void> _showDeleteAccountDialog(BuildContext context) async {
    final result = await GlassDialog.showConfirmDialog(
      context,
      title: '注销账号',
      message: '注销后，你的所有数据将被永久删除，无法恢复。确定要继续吗？',
      confirmText: '注销',
      cancelText: '取消',
    );

    if (result == true && context.mounted) {
      // TODO: 执行注销账号操作
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('账号注销功能开发中')),
      );
    }
  }
}