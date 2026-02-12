import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';

/// 评论项组件 - 极简白灰风格
/// 设计理念：内容至上、扁平化、清晰的层级关系
class CommentItem extends StatelessWidget {
  final Map<String, dynamic> comment;
  final bool isDark;
  final VoidCallback? onLike;
  final VoidCallback? onReply;
  final VoidCallback? onUserTap;

  const CommentItem({
    super.key,
    required this.comment,
    required this.isDark,
    this.onLike,
    this.onReply,
    this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    // 数据解析
    final author = comment['author'] is Map<String, dynamic>
        ? comment['author'] as Map<String, dynamic>
        : <String, dynamic>{};
    final content = comment['content'] as String? ?? '';
    final createdAt = comment['createdAt'];
    final likesCount = (comment['likesCount'] as num?)?.toInt() ?? 0;
    final isLiked = comment['isLiked'] == true;
    final replies = comment['replies'] is List ? comment['replies'] as List : [];
    final avatarUrl = author['avatar'] as String? ?? '';
    final nickname = author['nickname'] as String? ?? '匿名用户';
    final isVerified = author['isVerified'] == true;

    // 无效评论过滤
    if (content.isEmpty && (comment['id'] == '0' || comment['id'] == 0)) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSecondaryBackground
            : AppColors.lightSecondaryBackground,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 头部：头像 + 用户信息 + 时间
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 头像
              _buildAvatar(avatarUrl),
              const SizedBox(width: 12),
              // 用户名称和验证标识
              Expanded(
                child: GestureDetector(
                  onTap: onUserTap,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          nickname,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkLabel
                                : AppColors.lightLabel,
                            letterSpacing: -0.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isVerified) ...[
                        const SizedBox(width: 4),
                        Icon(
                          PhosphorIcons.sealCheck(),
                          size: 14,
                          color: isDark
                              ? AppColors.darkSecondaryLabel
                              : AppColors.lightSecondaryLabel,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // 时间
              Text(
                _formatTime(createdAt),
                style: TextStyle(
                  fontSize: AppConstants.fontSizeXS,
                  color: isDark
                      ? AppColors.darkTertiaryLabel
                      : AppColors.lightTertiaryLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 评论内容
          Text(
            content,
            style: TextStyle(
              fontSize: AppConstants.fontSizeM,
              color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
              height: 1.6,
              letterSpacing: 0.1,
            ),
          ),
          // 回复列表
          if (replies.isNotEmpty) _buildRepliesList(replies),
          const SizedBox(height: 12),
          // 底部操作栏
          _buildActionBar(isLiked, likesCount),
        ],
      ),
    );
  }

  /// 构建头像
  Widget _buildAvatar(String avatarUrl) {
    return GestureDetector(
      onTap: onUserTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDark ? AppColors.darkFill : AppColors.lightFill,
        ),
        child: ClipOval(
          child: avatarUrl.isNotEmpty
              ? Image.network(
                  avatarUrl,
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return _buildDefaultAvatar();
                  },
                )
              : _buildDefaultAvatar(),
        ),
      ),
    );
  }

  /// 默认头像
  Widget _buildDefaultAvatar() {
    return Icon(
      PhosphorIcons.user(),
      size: 18,
      color: isDark
          ? AppColors.darkTertiaryLabel
          : AppColors.lightTertiaryLabel,
    );
  }

  /// 构建回复列表
  Widget _buildRepliesList(List<dynamic> replies) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkFill : AppColors.lightFill,
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...replies.map<Widget>((reply) {
            if (reply is! Map<String, dynamic>) {
              return const SizedBox.shrink();
            }
            final replyAuthor = reply['author'] is Map<String, dynamic>
                ? reply['author'] as Map<String, dynamic>
                : <String, dynamic>{};
            final replyNickname = replyAuthor['nickname'] as String? ?? '匿名用户';
            final replyContent = reply['content'] as String? ?? '';
            final replyTo = reply['replyTo'] as String?;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeS,
                    color: isDark
                        ? AppColors.darkSecondaryLabel
                        : AppColors.lightSecondaryLabel,
                    height: 1.5,
                  ),
                  children: [
                    TextSpan(
                      text: replyNickname,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkLabel
                            : AppColors.lightLabel,
                      ),
                    ),
                    if (replyTo != null) ...[
                      TextSpan(
                        text: ' 回复 ',
                        style: TextStyle(
                          color: isDark
                              ? AppColors.darkTertiaryLabel
                              : AppColors.lightTertiaryLabel,
                        ),
                      ),
                      TextSpan(
                        text: replyTo,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkLabel
                              : AppColors.lightLabel,
                        ),
                      ),
                    ],
                    TextSpan(
                      text: '：$replyContent',
                    ),
                  ],
                ),
              ),
            );
          }),
          // 查看更多回复
          if (replies.length >= 3)
            GestureDetector(
              onTap: onReply,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '查看全部回复',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeS,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? AppColors.darkSecondaryLabel
                        : AppColors.lightSecondaryLabel,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// 构建操作栏
  Widget _buildActionBar(bool isLiked, int likesCount) {
    return Row(
      children: [
        // 点赞按钮
        _buildActionButton(
          icon: isLiked
              ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
              : PhosphorIcons.heart(),
          label: likesCount > 0 ? '$likesCount' : '点赞',
          color: isLiked
              ? const Color(0xFFFF2442)
              : (isDark
                  ? AppColors.darkTertiaryLabel
                  : AppColors.lightTertiaryLabel),
          onTap: onLike,
        ),
        const SizedBox(width: 20),
        // 回复按钮
        _buildActionButton(
          icon: PhosphorIcons.arrowBendUpLeft(),
          label: '回复',
          color: isDark
              ? AppColors.darkTertiaryLabel
              : AppColors.lightTertiaryLabel,
          onTap: onReply,
        ),
      ],
    );
  }

  /// 构建操作按钮
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeXS,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// 格式化时间
  String _formatTime(dynamic time) {
    if (time is DateTime) {
      final now = DateTime.now();
      final difference = now.difference(time);

      if (difference.inMinutes < 1) {
        return '刚刚';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes}分钟前';
      } else if (difference.inHours < 24) {
        return '${difference.inHours}小时前';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}天前';
      } else if (difference.inDays < 30) {
        return '${time.month}月${time.day}日';
      } else {
        return '${time.year}年${time.month}月';
      }
    }
    return '';
  }
}

/// 评论输入框组件
class CommentInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isDark;
  final VoidCallback? onSubmit;
  final String? hintText;

  const CommentInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isDark,
    this.onSubmit,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkFill : AppColors.lightFill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        style: TextStyle(
          fontSize: AppConstants.fontSizeM,
          color: isDark ? AppColors.darkLabel : AppColors.lightLabel,
        ),
        decoration: InputDecoration(
          hintText: hintText ?? '说点什么...',
          hintStyle: TextStyle(
            fontSize: AppConstants.fontSizeM,
            color: isDark
                ? AppColors.darkTertiaryLabel
                : AppColors.lightTertiaryLabel,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          border: InputBorder.none,
          isDense: true,
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, child) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return GestureDetector(
                onTap: onSubmit,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white : Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    PhosphorIcons.paperPlaneRight(),
                    size: 14,
                    color: isDark ? Colors.black : Colors.white,
                  ),
                ),
              );
            },
          ),
        ),
        onSubmitted: (_) => onSubmit?.call(),
      ),
    );
  }
}
