import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../blocs/settings_bloc.dart';

/// 隐私设置页面
class PrivacySettingsPage extends StatelessWidget {
  const PrivacySettingsPage({super.key});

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
          '隐私设置',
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
              // 账号隐私
              _buildSectionHeader(context, '账号隐私'),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.lock(),
                title: '私密账号',
                subtitle: '开启后，只有你批准的用户才能关注你并查看你的内容',
                value: state.privateAccount,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(PrivateAccountToggled(value));
                },
              ),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.circlesThreePlus(),
                                  title: '显示在线状态',                subtitle: '允许其他用户看到你的在线状态',
                value: state.showActivityStatus,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(ShowActivityStatusToggled(value));
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 互动隐私
              _buildSectionHeader(context, '互动隐私'),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.tag(),
                title: '允许被标记',
                subtitle: '允许其他用户在帖子中标记你',
                value: state.allowTagging,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(AllowTaggingToggled(value));
                },
              ),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.at(),
                title: '允许被提及',
                subtitle: '允许其他用户在评论和帖子中提及你',
                value: state.allowMentions,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(AllowMentionsToggled(value));
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 搜索隐私
              _buildSectionHeader(context, '搜索隐私'),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.phone(),
                title: '允许通过手机号找到我',
                subtitle: '其他用户可以通过手机号搜索到你',
                value: state.allowSearchByPhone,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(AllowSearchByPhoneToggled(value));
                },
              ),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.envelope(),
                title: '允许通过邮箱找到我',
                subtitle: '其他用户可以通过邮箱搜索到你',
                value: state.allowSearchByEmail,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(AllowSearchByEmailToggled(value));
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 数据使用
              _buildSectionHeader(context, '数据使用'),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.video(),
                title: '自动播放视频',
                subtitle: '在 Wi-Fi 和移动数据下自动播放视频',
                value: state.autoPlayVideos,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(AutoPlayVideosToggled(value));
                },
              ),
              _buildSwitchTile(
                context,
                icon: PhosphorIcons.gauge(),
                title: '省流量模式',
                subtitle: '减少数据使用量，降低图片和视频质量',
                value: state.dataSaverMode,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(DataSaverToggled(value));
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 黑名单管理
              _buildSectionHeader(context, '黑名单'),
              GlassListTile(
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.fillColor(brightness),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    PhosphorIcons.users(),
                    color: labelColor,
                    size: 18,
                  ),
                ),
                title: const Text('黑名单管理'),
                subtitle: const Text('管理被你拉黑的用户'),
                trailing: Icon(
                  PhosphorIcons.caretRight(),
                  color: AppColors.secondaryLabelColor(brightness),
                  size: 18,
                ),
                onTap: () {
                  // TODO: 跳转到黑名单管理页面
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('黑名单管理功能开发中')),
                  );
                },
              ),

              const SizedBox(height: AppConstants.spacingL),

              // 隐私说明
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingL,
                ),
                child: Text(
                  '了解更多关于隐私设置的信息，请查看我们的隐私政策。',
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
        onChanged: onChanged,
        activeColor: AppColors.accent,
      ),
    );
  }
}
