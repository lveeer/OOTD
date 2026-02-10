import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';

/// 关于我们页面
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const String _privacyUrl = 'https://www.example.com/privacy';
  static const String _termsUrl = 'https://www.example.com/terms';
  static const String _websiteUrl = 'https://www.example.com';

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
          '关于我们',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingL),
        children: [
          // App 信息
          Center(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.fillColor(brightness),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    PhosphorIcons.tShirt(),
                    color: AppColors.accent,
                    size: 40,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingM),
                Text(
                  AppConstants.appName,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: AppConstants.fontSizeXL,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingS),
                Text(
                  '版本 ${AppConstants.appVersion}',
                  style: TextStyle(
                    color: AppColors.secondaryLabelColor(brightness),
                    fontSize: AppConstants.fontSizeS,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacingXL),

          // 简介
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingL,
            ),
            child: Text(
              '今日穿搭是一个时尚穿搭分享社区，帮助发现和分享你的每日穿搭灵感。',
              style: TextStyle(
                color: AppColors.secondaryLabelColor(brightness),
                fontSize: AppConstants.fontSizeM,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: AppConstants.spacingXL),

          // 功能介绍
          _buildSectionHeader(context, '功能介绍'),
          _buildFeatureItem(
            context,
            icon: PhosphorIcons.users(),
            title: '分享穿搭',
            description: '发布你的每日穿搭，与他人交流',
          ),
          _buildFeatureItem(
            context,
            icon: PhosphorIcons.magnifyingGlass(),
            title: '发现灵感',
            description: '浏览海量穿搭内容，获取灵感',
          ),
          _buildFeatureItem(
            context,
            icon: PhosphorIcons.tag(),
            title: '商品标签',
            description: '标记穿搭商品，一键购买同款',
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 相关链接
          _buildSectionHeader(context, '相关链接'),
          _buildLinkTile(
            context,
            icon: PhosphorIcons.shieldCheck(),
            title: '隐私政策',
            url: _privacyUrl,
          ),
          _buildLinkTile(
            context,
            icon: PhosphorIcons.fileText(),
            title: '用户协议',
            url: _termsUrl,
          ),
          _buildLinkTile(
            context,
            icon: PhosphorIcons.globe(),
            title: '官方网站',
            url: _websiteUrl,
          ),

          const SizedBox(height: AppConstants.spacingXL),

          // 版权信息
          Center(
            child: Column(
              children: [
                Text(
                  '© 2024 今日穿搭',
                  style: TextStyle(
                    color: AppColors.secondaryLabelColor(brightness),
                    fontSize: AppConstants.fontSizeXS,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingXS),
                Text(
                  'All rights reserved',
                  style: TextStyle(
                    color: AppColors.secondaryLabelColor(brightness),
                    fontSize: AppConstants.fontSizeXS,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),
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

  Widget _buildFeatureItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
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
      subtitle: Text(description),
    );
  }

  Widget _buildLinkTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String url,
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
      trailing: Icon(
        PhosphorIcons.arrowSquareOut(),
        color: AppColors.secondaryLabelColor(brightness),
        size: 18,
      ),
      onTap: () => _launchUrl(url),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}