import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'core/constants/app_constants.dart';
import 'core/di/injection_container.dart' as di;
import 'core/storage/hive_helper.dart';
import 'core/storage/secure_storage_helper.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
import 'core/theme/theme_bloc.dart';
import 'features/auth/presentation/blocs/auth_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/feed/presentation/blocs/feed_bloc.dart';
import 'features/feed/presentation/pages/feed_page.dart';
import 'features/discover/presentation/blocs/discover_bloc.dart';
import 'features/discover/presentation/pages/discover_page.dart';
import 'features/message/domain/entities/message_entity.dart';
import 'features/message/presentation/blocs/chat_bloc.dart';
import 'features/message/presentation/blocs/message_bloc.dart';
import 'features/message/presentation/blocs/message_event.dart';
import 'features/message/presentation/blocs/message_state.dart';
import 'features/message/presentation/blocs/websocket_bloc.dart';
import 'features/message/presentation/pages/chat_page.dart';
import 'features/message/presentation/pages/message_page.dart';
import 'features/post_editor/presentation/blocs/post_editor_bloc.dart';
import 'features/post_editor/presentation/pages/post_editor_page.dart';
import 'features/user_profile/presentation/blocs/settings_bloc.dart';
import 'features/user_profile/presentation/pages/my_profile_page.dart';
import 'shared/services/notification_service.dart';
import 'shared/widgets/app_drawer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.instance.init();
  await di.configureDependencies();

  // 初始化本地通知服务
  final notificationService = NotificationService();
  await notificationService.initialize();
  await notificationService.createNotificationChannel();

  runApp(const OOTDApp());
}

class OOTDApp extends StatelessWidget {
  const OOTDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(
            loginUseCase: di.getIt(),
            registerUseCase: di.getIt(),
            sendSmsCodeUseCase: di.getIt(),
            authRepository: di.getIt(),
          )..add(AuthCheckRequested()),
        ),
        BlocProvider(
          create: (context) => FeedBloc(
            getFeedUseCase: di.getIt(),
            feedRepository: di.getIt(),
          ),
        ),
        BlocProvider(
          create: (context) => DiscoverBloc(
            di.getIt(),
            di.getIt(),
            di.getIt(),
            di.getIt(),
            di.getIt(),
            di.getIt(),
          ),
        ),
        BlocProvider(
          create: (context) => MessageBloc(
            getConversations: di.getIt(),
            getNotifications: di.getIt(),
            markConversationAsRead: di.getIt(),
            markNotificationAsRead: di.getIt(),
            webSocketService: di.getIt(),
            notificationService: di.getIt(),
          ),
        ),
        BlocProvider(
          create: (context) => di.getIt<WebSocketBloc>(),
        ),
        BlocProvider(
          create: (context) => ThemeBloc()..add(const ThemeLoaded()),
        ),
        BlocProvider(
          create: (context) => SettingsBloc()..add(const SettingsLoaded()),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}

/// 认证包装器 - 处理登录状态检查和路由
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state is AuthUnauthenticated) {
          // 未登录,跳转到登录页
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (route) => false,
          );
          // 断开 WebSocket 连接
          context.read<WebSocketBloc>().add(const WebSocketDisconnectRequested());
        } else if (state is AuthAuthenticated) {
          // 登录成功，连接 WebSocket 并加载消息列表
          AppLogger.info('AuthAuthenticated - 准备连接 WebSocket, userId: ${state.user.id}');
          final token = await di.getIt<SecureStorageHelper>().getToken();
          AppLogger.info('从 SecureStorage 获取 token: ${token != null ? '成功 (长度: ${token.length})' : '失败 (null)'}');
          if (token != null && token.isNotEmpty) {
            if (context.mounted) {
              AppLogger.info('触发 WebSocketConnectRequested 事件');
              context.read<WebSocketBloc>().add(
                WebSocketConnectRequested(
                  userId: state.user.id,
                  token: token,
                ),
              );
              // 同时加载消息列表，确保 WebSocket 消息能被正确处理
              AppLogger.info('登录成功，加载消息列表');
              context.read<MessageBloc>().add(const MessageFetchConversationsRequested());
              // 重新订阅 WebSocket 流，确保能收到消息
              AppLogger.info('重新订阅 WebSocket 流');
              context.read<MessageBloc>().resubscribeToWebSocket();
            }
          } else {
            AppLogger.warning('Token 为空，无法连接 WebSocket');
          }
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthLoading || state is AuthInitial) {
            // 显示加载页面
            return Scaffold(
              backgroundColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.white
                  : Colors.black,
              body: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Colors.black
                      : Colors.white,
                ),
              ),
            );
          } else if (state is AuthAuthenticated) {
            // 已登录,显示主页
            return const MainScreen();
          } else {
            // 未认证状态，显示加载页面等待 listener 跳转登录页
            return Scaffold(
              backgroundColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.white
                  : Colors.black,
              body: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Colors.black
                      : Colors.white,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  int _unreadMessageCount = 0;
  int _unreadNotificationCount = 0;
  int _messageInitialTabIndex = 0; // 消息页面初始标签页（0: 私信, 1: 通知）

  List<Widget> get _pages => [
    const FeedPage(),
    const DiscoverPage(),
    MessagePage(
      key: ValueKey<int>(_messageInitialTabIndex),
      initialTabIndex: _messageInitialTabIndex,
    ),
    MyProfilePage(authRepository: di.getIt()),
  ];

  @override
  void initState() {
    super.initState();
    // 初始加载时获取未读消息数
    context.read<MessageBloc>().add(const MessageFetchConversationsRequested());
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    int? badgeCount,
  }) {
    final isSelected = _currentIndex == index;
    final brightness = Theme.of(context).brightness;
    final selectedColor =
        brightness == Brightness.light ? Colors.black : Colors.white;
    final unselectedColor = brightness == Brightness.light
        ? const Color(0xFF8E8E93)
        : const Color(0xFF8E8E93);

    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
          // 如果点击消息图标，重置为私信标签
          if (index == 2) {
            _messageInitialTabIndex = 0;
          }
        });
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                isSelected ? activeIcon : icon,
                size: 24,
                color: isSelected ? selectedColor : unselectedColor,
              ),
              // 未读消息红点
              if (badgeCount != null && badgeCount > 0)
                Positioned(
                  right: -6,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      badgeCount > 99 ? '99+' : badgeCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              color: isSelected ? selectedColor : unselectedColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostButton(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return SizedBox(
      width: 86,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => PostEditorBloc(
                  di.getIt(),
                ),
                child: const PostEditorPage(),
              ),
            ),
          );
        },
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Center(
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isDark ? Colors.white : Colors.black,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.white.withOpacity(0.15)
                      : Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              PhosphorIcons.plus(),
              color: isDark ? Colors.black : Colors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }

  /// 显示消息气泡通知 - 极简白灰风格
  void _showMessageBubble(
    BuildContext context, {
    required String name,
    required String message,
    String? avatar,
    required VoidCallback onTap,
    bool isNotification = false,
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    
    // 使用 AppColors 的颜色系统
    final bgColor = isDark ? AppColors.darkBackground : AppColors.lightBackground;
    final textColor = isDark ? AppColors.darkLabel : AppColors.lightLabel;
    final secondaryTextColor = isDark ? AppColors.darkSecondaryLabel : AppColors.lightSecondaryLabel;
    final separatorColor = isDark ? AppColors.darkSeparator : AppColors.lightSeparator;
    
    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            onTap: () {
              overlayEntry.remove();
              onTap();
            },
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                final opacity = value.clamp(0.0, 1.0);
                return Opacity(
                  opacity: opacity,
                  child: Transform.translate(
                    offset: Offset(0, (1 - value) * -20),
                    child: child,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: separatorColor,
                    width: 0.5,
                  ),
                  // 极简风格：无阴影
                ),
                child: Row(
                  children: [
                    // 头像 - 扁平设计
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.grey800 : AppColors.grey200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: avatar != null && avatar.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.network(
                                avatar,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Center(
                                    child: Text(
                                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                          : Center(
                              child: Text(
                                name.isNotEmpty ? name[0].toUpperCase() : '?',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(width: 16),
                    // 消息内容
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            name,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            message,
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // 箭头 - 极简线条
                    Icon(
                      Icons.chevron_right,
                      color: secondaryTextColor,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    
    overlay.insert(overlayEntry);
    
    // 4秒后自动移除
    Future.delayed(const Duration(seconds: 4), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  /// 跳转到聊天页面
  void _navigateToChatPage(BuildContext context, ConversationEntity conversation) {
    // 标记会话为已读
    context.read<MessageBloc>().add(
      MessageMarkAsRead(conversationId: conversation.id),
    );
    
    // 导航到聊天页面
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => ChatBloc(
            getMessages: di.getIt(),
            sendMessage: di.getIt(),
            markMessagesAsRead: di.getIt(),
            webSocketService: di.getIt(),
          ),
          child: ChatPage(
            conversationId: conversation.id,
            otherUserId: conversation.otherUserId,
            otherUserName: conversation.otherUserName,
            otherUserAvatar: conversation.otherUserAvatar,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MessageBloc, MessageState>(
      listener: (context, state) {
        // 监听未读消息数变化
        if (state is MessageConversationsLoaded) {
          final previousCount = _unreadMessageCount;
          final previousNotifCount = _unreadNotificationCount;
          final newCount = state.unreadCount;
          final newNotifCount = state.unreadNotificationCount;
          
          setState(() {
            _unreadMessageCount = newCount;
            _unreadNotificationCount = newNotifCount;
          });
          
          // 如果有新消息且不在消息页面，显示气泡通知
          // 使用更精确的判断：未读数增加且当前不在消息页面
          if (newCount > previousCount && _currentIndex != 2 && previousCount > 0) {
            // 查找最新的未读消息（第一个有未读消息的会话）
            final latestUnreadConv = state.conversations.firstWhere(
              (conv) => conv.unreadCount > 0 && conv.lastMessage != null,
              orElse: () => state.conversations.first,
            );
            
            if (latestUnreadConv.lastMessage != null) {
              _showMessageBubble(
                context,
                name: latestUnreadConv.otherUserName,
                message: latestUnreadConv.lastMessage!.content,
                avatar: latestUnreadConv.otherUserAvatar,
                onTap: () {
                  // 跳转到具体对话页面
                  _navigateToChatPage(context, latestUnreadConv);
                },
              );
            }
          }
          
          // 如果有新通知且不在消息页面，显示气泡通知
          if (newNotifCount > previousNotifCount && _currentIndex != 2) {
            final latestNotif = state.latestNotification;
            _showMessageBubble(
              context,
              name: latestNotif?.title.isNotEmpty == true ? latestNotif!.title : '新通知',
              message: latestNotif?.content.isNotEmpty == true ? latestNotif!.content : '您有新的系统通知',
              avatar: latestNotif?.actorAvatar,
              onTap: () {
                // 跳转到消息页面的通知标签页
                setState(() {
                  _messageInitialTabIndex = 1; // 切换到通知标签
                  _currentIndex = 2; // 跳转到消息页面
                });
              },
              isNotification: true,
            );
          }
        }
        
        // 监听未读通知数变化（当在通知标签页时）
        if (state is MessageNotificationsLoaded) {
          final previousCount = _unreadNotificationCount;
          final newCount = state.unreadCount;
          
          setState(() {
            _unreadNotificationCount = newCount;
          });
          
          // 如果有新通知且不在消息页面，显示气泡通知
          if (newCount > previousCount && _currentIndex != 2) {
            // 查找最新的未读通知
            final latestUnreadNotif = state.notifications.firstWhere(
              (notif) => !notif.isRead,
              orElse: () => state.notifications.first,
            );
            
            _showMessageBubble(
              context,
              name: latestUnreadNotif.title.isNotEmpty ? latestUnreadNotif.title : '新通知',
              message: latestUnreadNotif.content,
              avatar: latestUnreadNotif.actorAvatar,
              onTap: () {
                // 跳转到消息页面并切换到通知标签
                setState(() {
                  _messageInitialTabIndex = 1; // 切换到通知标签
                  _currentIndex = 2; // 跳转到消息页面
                });
              },
              isNotification: true,
            );
          }
        }
      },
      child: Scaffold(
        drawer: const AppDrawer(),
        body: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.white
                : Colors.black,
            border: Border(
              top: BorderSide(
                color: Theme.of(context).brightness == Brightness.light
                    ? const Color(0xFFE5E5E5)
                    : const Color(0xFF2A2A2A),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 56 + MediaQuery.of(context).padding.bottom,
              child: Row(
                children: [
                  // 左侧导航项：首页、发现
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildNavItem(
                            context,
                            icon: PhosphorIcons.house(),
                            activeIcon:
                                PhosphorIcons.house(PhosphorIconsStyle.fill),
                            label: '首页',
                            index: 0,
                          ),
                        ),
                        Expanded(
                          child: _buildNavItem(
                            context,
                            icon: PhosphorIcons.magnifyingGlass(),
                            activeIcon: PhosphorIcons.magnifyingGlass(
                                PhosphorIconsStyle.fill),
                            label: '发现',
                            index: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 中间发布按钮（FAB 样式）
                  _buildPostButton(context),
                  // 右侧导航项：消息、我的
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildNavItem(
                            context,
                            icon: PhosphorIcons.chatCircle(),
                            activeIcon: PhosphorIcons.chatCircle(
                                PhosphorIconsStyle.fill),
                            label: '消息',
                            index: 2,
                            badgeCount: _unreadMessageCount,
                          ),
                        ),
                        Expanded(
                          child: _buildNavItem(
                            context,
                            icon: PhosphorIcons.user(),
                            activeIcon:
                                PhosphorIcons.user(PhosphorIconsStyle.fill),
                            label: '我的',
                            index: 3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
