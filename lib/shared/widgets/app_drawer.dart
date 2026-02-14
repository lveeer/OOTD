import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/di/injection_container.dart' as di;
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/blocs/auth_bloc.dart';
import '../../features/message/presentation/pages/message_page.dart';
import '../../features/wallet/presentation/pages/wallet_page.dart';
import '../../features/user_profile/presentation/pages/my_products_page.dart';
import '../../features/user_profile/presentation/pages/collections_page.dart';
import '../../features/user_profile/presentation/pages/browse_history_page.dart';
import '../../features/user_profile/presentation/pages/help_feedback_page.dart';
import '../../features/user_profile/presentation/pages/my_profile_page.dart';

/// 应用侧边栏
class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  Map<String, dynamic>? _userData;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final authRepo = di.getIt<AuthRepository>();
    final result = await authRepo.getCurrentUser();
    result.fold(
      (failure) {
        // 忽略错误，保持默认状态
      },
      (user) {
        if (user != null && mounted) {
          setState(() {
            _userData = {
              'id': user.id,
              'nickname': user.nickname,
              'avatar': user.avatar,
            };
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? AppColors.darkLabel : AppColors.lightLabel;
    final secondaryTextColor = isDark ? AppColors.darkSecondaryLabel : AppColors.lightSecondaryLabel;
    final separatorColor = isDark ? AppColors.darkSeparator : AppColors.lightSeparator;

    return Drawer(
      backgroundColor: bgColor,
      child: SafeArea(
        child: Column(
          children: [
            // 用户信息头部
            _buildHeader(bgColor, textColor, secondaryTextColor, isDark),
            
            // 分隔线
            Divider(height: 1, thickness: 0.5, color: separatorColor),
            
            // 菜单项
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.shoppingBag(),
                    label: '我的商品',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MyProductsPage()),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.wallet(),
                    label: '我的钱包',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WalletPage()),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.bell(),
                    label: '通知中心',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MessagePage(initialTabIndex: 1),
                        ),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.star(),
                    label: '收藏夹',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CollectionsPage()),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.clockCounterClockwise(),
                    label: '浏览历史',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BrowseHistoryPage()),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  
                  // 分隔线
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    child: Divider(height: 1, thickness: 0.5, color: separatorColor),
                  ),
                  
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.gear(),
                    label: '设置',
                    onTap: () {
                      Navigator.pop(context);
                      // 跳转到设置页面
                      Navigator.pushNamed(context, '/settings');
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: PhosphorIcons.question(),
                    label: '帮助与反馈',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HelpFeedbackPage()),
                      );
                    },
                    isDark: isDark,
                    textColor: textColor,
                  ),
                ],
              ),
            ),
            
            // 底部退出登录
            Divider(height: 1, thickness: 0.5, color: separatorColor),
            _buildMenuItem(
              context: context,
              icon: PhosphorIcons.signOut(),
              label: '退出登录',
              onTap: () => _showLogoutDialog(context),
              isDark: isDark,
              textColor: Colors.red,
              isDestructive: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color bgColor, Color textColor, Color secondaryTextColor, bool isDark) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        // 跳转到个人资料页面
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MyProfilePage(authRepository: di.getIt()),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // 头像
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.grey700 : AppColors.grey200,
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: isDark ? AppColors.grey800 : AppColors.grey100,
                backgroundImage: _userData?['avatar'] != null && _userData!['avatar'].isNotEmpty
                    ? CachedNetworkImageProvider(_userData!['avatar'])
                    : null,
                child: _userData?['avatar'] == null || _userData!['avatar'].isEmpty
                    ? Icon(
                        PhosphorIcons.user(),
                        color: isDark ? AppColors.grey400 : AppColors.grey500,
                        size: 24,
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 16),
            // 用户名
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _userData?['nickname'] ?? '用户',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '查看并编辑个人资料',
                    style: TextStyle(
                      fontSize: 13,
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            // 箭头
            Icon(
              PhosphorIcons.caretRight(),
              color: secondaryTextColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDark,
    required Color textColor,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isDestructive ? Colors.red : textColor,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isDestructive ? Colors.red : textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('退出登录'),
        content: const Text('确定要退出当前账号吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context); // 关闭侧边栏
              // 触发登出
              context.read<AuthBloc>().add(LogoutRequested());
            },
            child: const Text(
              '退出',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}