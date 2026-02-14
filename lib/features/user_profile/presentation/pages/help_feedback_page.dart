import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/glass_card.dart';

/// 帮助与反馈页面
class HelpFeedbackPage extends StatefulWidget {
  const HelpFeedbackPage({super.key});

  @override
  State<HelpFeedbackPage> createState() => _HelpFeedbackPageState();
}

class _HelpFeedbackPageState extends State<HelpFeedbackPage> {
  final TextEditingController _feedbackController = TextEditingController();
  int _selectedType = 0;
  bool _isSubmitting = false;

  final List<String> _feedbackTypes = [
    '功能建议',
    '问题反馈',
    '内容投诉',
    '其他',
  ];

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    if (_feedbackController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入反馈内容')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // 模拟提交
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isSubmitting = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('感谢您的反馈，我们会尽快处理')),
      );
      _feedbackController.clear();
      setState(() {
        _selectedType = 0;
      });
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('无法打开链接')),
        );
      }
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
          '帮助与反馈',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        children: [
          // 常见问题
          _buildSectionHeader('常见问题', labelColor),
          const SizedBox(height: AppConstants.spacingS),
          _buildFaqItem(
            '如何发布穿搭？',
            '点击底部导航栏中间的"+"按钮，选择图片后即可编辑发布。',
            brightness,
            labelColor,
            secondaryLabelColor,
          ),
          _buildFaqItem(
            '如何添加商品标签？',
            '在发布编辑页，长按图片即可添加商品标签，可以从选品库选择或粘贴商品链接。',
            brightness,
            labelColor,
            secondaryLabelColor,
          ),
          _buildFaqItem(
            '如何获得佣金？',
            '当其他用户通过您的商品标签购买商品后，您将获得相应佣金。',
            brightness,
            labelColor,
            secondaryLabelColor,
          ),
          _buildFaqItem(
            '如何提现？',
            '进入"我的钱包"页面，点击提现按钮，绑定支付宝后即可提现。',
            brightness,
            labelColor,
            secondaryLabelColor,
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 联系我们
          _buildSectionHeader('联系我们', labelColor),
          const SizedBox(height: AppConstants.spacingS),
          GlassCard(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Column(
              children: [
                _buildContactItem(
                  PhosphorIcons.envelope(),
                  '邮箱',
                  'support@jinrichuanda.com',
                  brightness,
                  labelColor,
                  secondaryLabelColor,
                  onTap: () => _openUrl('mailto:support@jinrichuanda.com'),
                ),
                Divider(height: 24, color: AppColors.separatorColor(brightness)),
                _buildContactItem(
                  PhosphorIcons.chatCircleDots(),
                  '官方微信群',
                  '添加客服微信进群',
                  brightness,
                  labelColor,
                  secondaryLabelColor,
                ),
                Divider(height: 24, color: AppColors.separatorColor(brightness)),
                _buildContactItem(
                  PhosphorIcons.globe(),
                  '官方网站',
                  'www.jinrichuanda.com',
                  brightness,
                  labelColor,
                  secondaryLabelColor,
                  onTap: () => _openUrl('https://www.jinrichuanda.com'),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 意见反馈
          _buildSectionHeader('意见反馈', labelColor),
          const SizedBox(height: AppConstants.spacingS),
          GlassCard(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 反馈类型
                Text(
                  '反馈类型',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeM,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingS),
                Wrap(
                  spacing: 8,
                  children: List.generate(_feedbackTypes.length, (index) {
                    final isSelected = _selectedType == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedType = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accent
                              : AppColors.fillColor(brightness),
                          borderRadius: BorderRadius.circular(AppConstants.radiusL),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accent
                                : AppColors.separatorColor(brightness),
                          ),
                        ),
                        child: Text(
                          _feedbackTypes[index],
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: isSelected ? Colors.white : labelColor,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: AppConstants.spacingM),
                // 反馈内容
                Text(
                  '反馈内容',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeM,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingS),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.fillColor(brightness),
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                    border: Border.all(
                      color: AppColors.separatorColor(brightness),
                      width: 0.5,
                    ),
                  ),
                  child: TextField(
                    controller: _feedbackController,
                    maxLines: 5,
                    maxLength: 500,
                    decoration: InputDecoration(
                      hintText: '请详细描述您遇到的问题或建议...',
                      hintStyle: TextStyle(color: secondaryLabelColor),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(AppConstants.spacingM),
                      counterStyle: TextStyle(color: secondaryLabelColor, fontSize: 12),
                    ),
                    style: TextStyle(color: labelColor),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingM),
                // 提交按钮
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitFeedback,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppConstants.radiusM),
                      ),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            '提交反馈',
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeM,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacingL),

          // 关于
          Center(
            child: Column(
              children: [
                Text(
                  '今日穿搭 v${AppConstants.appVersion}',
                  style: TextStyle(
                    color: secondaryLabelColor,
                    fontSize: AppConstants.fontSizeS,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '© 2024 今日穿搭团队',
                  style: TextStyle(
                    color: AppColors.grey400,
                    fontSize: AppConstants.fontSizeXS,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.spacingXL),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Text(
      title,
      style: TextStyle(
        fontSize: AppConstants.fontSizeL,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }

  Widget _buildFaqItem(
    String question,
    String answer,
    Brightness brightness,
    Color labelColor,
    Color secondaryLabelColor,
  ) {
    return GlassCard(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      margin: const EdgeInsets.only(bottom: AppConstants.spacingS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                PhosphorIcons.question(),
                size: 18,
                color: AppColors.accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  question,
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeM,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 26),
            child: Text(
              answer,
              style: TextStyle(
                fontSize: AppConstants.fontSizeS,
                color: secondaryLabelColor,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
    IconData icon,
    String title,
    String value,
    Brightness brightness,
    Color labelColor,
    Color secondaryLabelColor, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusM),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.fillColor(brightness),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: labelColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeM,
                      fontWeight: FontWeight.w500,
                      color: labelColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeS,
                      color: secondaryLabelColor,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                PhosphorIcons.caretRight(),
                size: 18,
                color: secondaryLabelColor,
              ),
          ],
        ),
      ),
    );
  }
}
