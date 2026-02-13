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

/// 评论输入框组件 - 小红书风格
/// 点击后展开底部输入面板
class CommentInput extends StatefulWidget {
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
  State<CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<CommentInput> {
  void _showCommentInputModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      enableDrag: true,
      builder: (context) => _CommentInputModal(
        controller: widget.controller,
        focusNode: widget.focusNode,
        isDark: widget.isDark,
        hintText: widget.hintText,
        onSubmit: () {
          Navigator.of(context).pop();
          widget.onSubmit?.call();
        },
      ),
    ).then((_) {
      // 模态框关闭时清空焦点
      widget.focusNode.unfocus();
    });

    // 延迟确保模态框打开后再请求焦点
    Future.delayed(const Duration(milliseconds: 100), () {
      widget.focusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showCommentInputModal,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: widget.isDark ? AppColors.darkFill : AppColors.lightFill,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              PhosphorIcons.pencilSimple(),
              size: 16,
              color: widget.isDark
                  ? AppColors.darkTertiaryLabel
                  : AppColors.lightTertiaryLabel,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                widget.hintText ?? '说点什么...',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeM,
                  color: widget.isDark
                      ? AppColors.darkTertiaryLabel
                      : AppColors.lightTertiaryLabel,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              PhosphorIcons.paperPlaneRight(),
              size: 18,
              color: widget.isDark
                  ? AppColors.darkTertiaryLabel
                  : AppColors.lightTertiaryLabel,
            ),
          ],
        ),
      ),
    );
  }
}

/// 评论输入模态框
class _CommentInputModal extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isDark;
  final String? hintText;
  final VoidCallback? onSubmit;

  const _CommentInputModal({
    required this.controller,
    required this.focusNode,
    required this.isDark,
    this.hintText,
    this.onSubmit,
  });

  @override
  State<_CommentInputModal> createState() => _CommentInputModalState();
}

class _CommentInputModalState extends State<_CommentInputModal> {
  bool _showEmojiPicker = false;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;

    return AnimatedPadding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      child: Container(
        decoration: BoxDecoration(
          color: widget.isDark
              ? AppColors.darkSecondaryBackground
              : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 顶部拖动条
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: widget.isDark
                      ? AppColors.darkTertiaryLabel.withOpacity(0.3)
                      : AppColors.lightTertiaryLabel.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // 输入区域
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // 展开/收起按钮
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showEmojiPicker = false;
                        });
                        if (widget.focusNode.hasFocus) {
                          widget.focusNode.unfocus();
                        } else {
                          widget.focusNode.requestFocus();
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: widget.isDark
                              ? AppColors.darkFill
                              : AppColors.lightFill,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.arrowsOutSimple(),
                          size: 20,
                          color: widget.isDark
                              ? AppColors.darkSecondaryLabel
                              : AppColors.lightSecondaryLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // 输入框
                    Expanded(
                      child: Container(
                        constraints: const BoxConstraints(
                          minHeight: 44,
                          maxHeight: 120,
                        ),
                        decoration: BoxDecoration(
                          color: widget.isDark
                              ? AppColors.darkFill
                              : AppColors.lightFill,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: TextField(
                          controller: widget.controller,
                          focusNode: widget.focusNode,
                          maxLines: null,
                          textInputAction: TextInputAction.newline,
                          keyboardType: TextInputType.multiline,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeM,
                            color: widget.isDark
                                ? AppColors.darkLabel
                                : AppColors.lightLabel,
                            height: 1.4,
                          ),
                          decoration: InputDecoration(
                            hintText: widget.hintText ?? '说点什么...',
                            hintStyle: TextStyle(
                              fontSize: AppConstants.fontSizeM,
                              color: widget.isDark
                                  ? AppColors.darkTertiaryLabel
                                  : AppColors.lightTertiaryLabel,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // 发送按钮
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: widget.controller,
                      builder: (context, value, child) {
                        final hasText = value.text.trim().isNotEmpty;
                        return GestureDetector(
                          onTap: hasText ? widget.onSubmit : null,
                          behavior: HitTestBehavior.opaque,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: hasText
                                  ? (widget.isDark ? Colors.white : Colors.black)
                                  : (widget.isDark
                                      ? AppColors.darkFill
                                      : AppColors.lightFill),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              PhosphorIcons.paperPlaneRight(PhosphorIconsStyle.fill),
                              size: 22,
                              color: hasText
                                  ? (widget.isDark ? Colors.black : Colors.white)
                                  : (widget.isDark
                                      ? AppColors.darkTertiaryLabel
                                      : AppColors.lightTertiaryLabel),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // 快捷操作栏
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    // @按钮
                    _buildQuickActionButton(
                      icon: PhosphorIcons.at(),
                      label: '@',
                      onTap: () {
                        final text = widget.controller.text;
                        final selection = widget.controller.selection;
                        widget.controller.text =
                            '${text.substring(0, selection.start)}@${text.substring(selection.end)}';
                        widget.controller.selection = TextSelection.collapsed(
                          offset: selection.start + 1,
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    // #话题按钮
                    _buildQuickActionButton(
                      icon: PhosphorIcons.hash(),
                      label: '#',
                      onTap: () {
                        final text = widget.controller.text;
                        final selection = widget.controller.selection;
                        widget.controller.text =
                            '${text.substring(0, selection.start)}#${text.substring(selection.end)}';
                        widget.controller.selection = TextSelection.collapsed(
                          offset: selection.start + 1,
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    // 表情按钮
                    _buildQuickActionButton(
                      icon: _showEmojiPicker
                          ? PhosphorIcons.keyboard()
                          : PhosphorIcons.smiley(),
                      label: '',
                      onTap: () {
                        setState(() {
                          _showEmojiPicker = !_showEmojiPicker;
                        });
                        if (_showEmojiPicker) {
                          widget.focusNode.unfocus();
                        } else {
                          widget.focusNode.requestFocus();
                        }
                      },
                    ),
                    const Spacer(),
                    // 字数统计
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: widget.controller,
                      builder: (context, value, child) {
                        final length = value.text.length;
                        return Text(
                          '$length/500',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeXS,
                            color: length > 500
                                ? const Color(0xFFFF2442)
                                : (widget.isDark
                                    ? AppColors.darkTertiaryLabel
                                    : AppColors.lightTertiaryLabel),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // 表情选择器（可展开）
              if (_showEmojiPicker)
                Container(
                  height: 250,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: widget.isDark
                        ? AppColors.darkFill
                        : AppColors.lightFill,
                    border: Border(
                      top: BorderSide(
                        color: widget.isDark
                            ? AppColors.darkSeparator
                            : AppColors.lightSeparator,
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: _buildEmojiPicker(),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 22,
            color: widget.isDark
                ? AppColors.darkSecondaryLabel
                : AppColors.lightSecondaryLabel,
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: AppConstants.fontSizeM,
                fontWeight: FontWeight.w500,
                color: widget.isDark
                    ? AppColors.darkSecondaryLabel
                    : AppColors.lightSecondaryLabel,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmojiPicker() {
    final emojis = [
      '😀', '😃', '😄', '😁', '😆', '😅', '😂', '🤣',
      '😊', '😇', '🙂', '🙃', '😉', '😌', '😍', '🥰',
      '😘', '😗', '😙', '😚', '😋', '😛', '😝', '😜',
      '🤪', '🤨', '🧐', '🤓', '😎', '🥸', '🤩', '🥳',
      '😏', '😒', '😞', '😔', '😟', '😕', '🙁', '☹️',
      '😣', '😖', '😫', '😩', '🥺', '😢', '😭', '😤',
      '😠', '😡', '🤬', '🤯', '😳', '🥵', '🥶', '😱',
      '😨', '😰', '😥', '😓', '🤗', '🤔', '🤭', '🤫',
      '👍', '👎', '👏', '🙌', '🤝', '👊', '✊', '🤛',
      '❤️', '🧡', '💛', '💚', '💙', '💜', '🖤', '🤍',
      '🔥', '⭐', '✨', '💫', '💥', '💢', '💦', '💨',
      '🎉', '🎊', '🎁', '🎈', '🌟', '💡', '❗', '❓',
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
        childAspectRatio: 1,
      ),
      itemCount: emojis.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            final text = widget.controller.text;
            final selection = widget.controller.selection;
            widget.controller.text =
                text.substring(0, selection.start) +
                    emojis[index] +
                    text.substring(selection.end);
            widget.controller.selection = TextSelection.collapsed(
              offset: selection.start + emojis[index].length,
            );
          },
          behavior: HitTestBehavior.opaque,
          child: Center(
            child: Text(
              emojis[index],
              style: const TextStyle(fontSize: 28),
            ),
          ),
        );
      },
    );
  }
}
