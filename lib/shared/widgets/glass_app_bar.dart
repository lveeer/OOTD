import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';

/// 极简白灰风格应用栏
/// 扁平设计，无模糊，纯色背景，无阴影
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final bool centerTitle;
  final bool largeTitle;
  final PreferredSizeWidget? bottom;
  final double? elevation;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback? onLeadingTap;
  final bool enableHapticFeedback;
  final double horizontalPadding;

  const GlassAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.centerTitle = false, // 改为 false，标题靠左
    this.largeTitle = false,
    this.bottom,
    this.elevation,
    this.backgroundColor,
    this.foregroundColor,
    this.onLeadingTap,
    this.enableHapticFeedback = true,
    this.horizontalPadding = 16,
  });

  @override
  Size get preferredSize {
    final contentHeight = largeTitle ? 72.0 : 40.0;
    final verticalPadding = largeTitle ? 12.0 : 8.0;
    double height = 24.0 + contentHeight + verticalPadding; // 24 是默认顶部安全区域
    if (bottom != null) {
      height += bottom!.preferredSize.height;
    }
    return Size.fromHeight(height);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final glassColor = backgroundColor ?? AppColors.glassColor(brightness);
    final fgColor = foregroundColor ?? AppColors.labelColor(brightness);
    final borderColor = brightness == Brightness.light
        ? AppColors.glassBorderLight
        : AppColors.glassBorderDark;

    final topPadding = MediaQuery.of(context).padding.top;
    final contentHeight = largeTitle ? 72.0 : 40.0;
    final verticalPadding = largeTitle ? 12.0 : 8.0;
    final totalHeight = topPadding + contentHeight + verticalPadding + (bottom?.preferredSize.height ?? 0);

    return Container(
      height: totalHeight,
      decoration: BoxDecoration(
        color: glassColor,
        border: Border(
          bottom: BorderSide(
            color: borderColor,
            width: 0.5,
          ),
        ),
        boxShadow: [],
      ),
      child: Stack(
        children: [
          _buildAppBar(context, fgColor),
          if (bottom != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: bottom!,
            ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, Color fgColor) {
    final theme = Theme.of(context);
    final hasBack = Navigator.of(context).canPop();
    final verticalPadding = largeTitle ? 12.0 : 8.0;

    return Padding(
      padding: EdgeInsets.only(
        left: horizontalPadding,
        right: horizontalPadding,
        top: MediaQuery.of(context).padding.top,
        bottom: verticalPadding,
      ),
      child: SizedBox(
        height: largeTitle ? 72.0 : 40.0,
        child: Row(
          children: [
            // 左侧按钮
            if (leading != null)
              leading!
            else if (automaticallyImplyLeading && hasBack)
              _buildBackButton(context, fgColor),
            // 标题
            Expanded(
              child: titleWidget ??
                  (title != null
                      ? Text(
                          title!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: fgColor,
                            fontSize: largeTitle ? 20 : 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                          textAlign:
                              centerTitle ? TextAlign.center : TextAlign.start,
                        )
                      : const SizedBox()),
            ),
            // 右侧操作按钮
            if (actions != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: actions!,
              )
            else
              const SizedBox(width: 40), // 平衡布局
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, Color fgColor) {
    return SizedBox(
      width: 40,
      height: 40,
      child: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
        color: fgColor,
        onPressed: () {
          if (enableHapticFeedback) {
            AppTheme.lightImpact();
          }
          if (onLeadingTap != null) {
            onLeadingTap!();
          } else {
            Navigator.of(context).pop();
          }
        },
        splashColor: fgColor.withOpacity(0.1),
        highlightColor: fgColor.withOpacity(0.05),
        padding: EdgeInsets.zero,
        iconSize: 20,
      ),
    );
  }
}

/// iOS HIG 风格大标题应用栏
/// 用于页面顶部的大标题展示
class GlassLargeTitleAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback? onLeadingTap;

  const GlassLargeTitleAppBar({
    super.key,
    required this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.bottom,
    this.backgroundColor,
    this.foregroundColor,
    this.onLeadingTap,
  });

  @override
  Size get preferredSize {
    double height = 96;
    if (bottom != null) {
      height += bottom!.preferredSize.height;
    }
    return Size.fromHeight(height);
  }

  @override
  Widget build(BuildContext context) {
    return GlassAppBar(
      title: title,
      titleWidget: titleWidget,
      actions: actions,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      largeTitle: true,
      bottom: bottom,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      onLeadingTap: onLeadingTap,
    );
  }
}

/// iOS HIG 风格透明应用栏
/// 用于需要完全透明的场景（如图片详情页）
class GlassTransparentAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final bool centerTitle;
  final Color? foregroundColor;
  final VoidCallback? onLeadingTap;

  const GlassTransparentAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.centerTitle = true,
    this.foregroundColor,
    this.onLeadingTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fgColor = foregroundColor ??
        (theme.brightness == Brightness.light ? Colors.black87 : Colors.white);

    return AppBar(
      title: titleWidget ??
          (title != null
              ? Text(
                  title!,
                  style: TextStyle(
                    color: fgColor,
                    fontSize: AppConstants.fontSizeL,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                  ),
                )
              : null),
      centerTitle: centerTitle,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: leading ??
          (automaticallyImplyLeading && Navigator.of(context).canPop()
              ? _buildBackButton(context, fgColor)
              : null),
      actions: actions,
      iconTheme: IconThemeData(color: fgColor),
      systemOverlayStyle: theme.brightness == Brightness.light
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
    );
  }

  Widget _buildBackButton(BuildContext context, Color fgColor) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
      color: fgColor,
      onPressed: () {
        AppTheme.lightImpact();
        if (onLeadingTap != null) {
          onLeadingTap!();
        } else {
          Navigator.of(context).pop();
        }
      },
      splashColor: fgColor.withOpacity(0.1),
      highlightColor: fgColor.withOpacity(0.05),
    );
  }
}
