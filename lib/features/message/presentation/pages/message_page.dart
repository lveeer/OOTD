import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/widgets/empty_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/entities/message_entity.dart';
import '../blocs/message_bloc.dart';
import '../blocs/message_event.dart';
import '../blocs/message_state.dart';
import '../blocs/chat_bloc.dart';
import '../blocs/websocket_bloc.dart';
import '../widgets/conversation_item.dart';
import '../widgets/notification_item.dart';
import 'chat_page.dart';

class MessagePage extends StatefulWidget {
  final int initialTabIndex;

  const MessagePage({
    super.key,
    this.initialTabIndex = 0,
  });

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );
    _tabController.addListener(_onTabChanged);
    // 根据初始 Tab 加载对应数据
    if (widget.initialTabIndex == 0) {
      context.read<MessageBloc>().add(const MessageFetchConversationsRequested());
    } else {
      // 如果从通知标签页进入，先触发 TabChanged 事件重置未读通知计数
      context.read<MessageBloc>().add(const MessageTabChanged(tabIndex: 1));
      context.read<MessageBloc>().add(const MessageFetchNotificationsRequested());
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) {
      context
          .read<MessageBloc>()
          .add(MessageTabChanged(tabIndex: _tabController.index));
    }
  }

  void _onRefresh() async {
    context.read<MessageBloc>().add(const MessageRefreshRequested());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    return BlocListener<WebSocketBloc, WebSocketState>(
      listener: (context, state) {
        if (state is WebSocketConnected) {
          AppLogger.info('MessagePage: WebSocket 已连接', tag: 'MessagePage');
        } else if (state is WebSocketDisconnected) {
          AppLogger.info('MessagePage: WebSocket 已断开', tag: 'MessagePage');
        } else if (state is WebSocketError) {
          AppLogger.error('MessagePage: WebSocket 错误 - ${state.message}', tag: 'MessagePage');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('消息'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: labelColor,
          unselectedLabelColor: secondaryLabelColor,
          indicatorColor: labelColor,
          indicatorWeight: 2,
          labelStyle: const TextStyle(
            fontSize: AppConstants.fontSizeM,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: AppConstants.fontSizeM,
            fontWeight: FontWeight.w400,
          ),
          tabs: const [
            Tab(text: '私信'),
            Tab(text: '通知'),
          ],
        ),
      ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildConversationsTab(),
            _buildNotificationsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationsTab() {
    return BlocConsumer<MessageBloc, MessageState>(
      listener: (context, state) {
        if (state is MessageConversationsLoaded) {
          _refreshController.refreshCompleted();
        } else if (state is MessageError) {
          _refreshController.refreshFailed();
        }
      },
      builder: (context, state) {
        if (state is MessageLoading || state is MessageInitial) {
          return const LoadingWidget(message: '加载中...');
        }

        if (state is MessageError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const EmptyWidget(
                  message: '加载失败',
                  subtitle: '请检查网络连接后重试',
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: _onRefresh,
                  child: const Text('重试'),
                ),
              ],
            ),
          );
        }

        // 从状态中获取会话列表
        List<ConversationEntity> conversations = [];
        if (state is MessageConversationsLoaded) {
          conversations = state.conversations;
        }

        if (conversations.isEmpty) {
          return const EmptyWidget(
            message: '暂无私信',
            subtitle: '快去关注更多达人吧',
          );
        }

        return SmartRefresher(
          controller: _refreshController,
          onRefresh: _onRefresh,
          enablePullUp: false,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: conversations.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                indent: 76,
                color: AppColors.separatorColor(Theme.of(context).brightness),
              ),
              itemBuilder: (context, index) {
                return ConversationItem(
                  conversation: conversations[index],
                  onTap: () {
                    context.read<MessageBloc>().add(
                          MessageMarkAsRead(
                            conversationId: conversations[index].id,
                          ),
                        );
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
                            conversationId: conversations[index].id,
                            otherUserId: conversations[index].otherUserId,
                            otherUserName: conversations[index].otherUserName,
                            otherUserAvatar:
                                conversations[index].otherUserAvatar,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
      },
    );
  }

  Widget _buildNotificationsTab() {
    return BlocConsumer<MessageBloc, MessageState>(
      listener: (context, state) {
        if (state is MessageNotificationsLoaded) {
          _refreshController.refreshCompleted();
        } else if (state is MessageError) {
          _refreshController.refreshFailed();
        }
      },
      builder: (context, state) {
        if (state is MessageLoading || state is MessageInitial) {
          return const LoadingWidget(message: '加载中...');
        }

        if (state is MessageError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const EmptyWidget(
                  message: '加载失败',
                  subtitle: '请检查网络连接后重试',
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: _onRefresh,
                  child: const Text('重试'),
                ),
              ],
            ),
          );
        }

        // 从状态中获取通知列表
        List<NotificationEntity> notifications = [];
        if (state is MessageNotificationsLoaded) {
          notifications = state.notifications;
        }

        if (notifications.isEmpty) {
          return const EmptyWidget(
            message: '暂无通知',
            subtitle: '有新消息时会在这里显示',
          );
        }

        return SmartRefresher(
          controller: _refreshController,
          onRefresh: _onRefresh,
          enablePullUp: false,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: notifications.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                indent: 76,
                color: AppColors.separatorColor(Theme.of(context).brightness),
              ),
              itemBuilder: (context, index) {
                return NotificationItem(
                  notification: notifications[index],
                  onTap: () {
                    context.read<MessageBloc>().add(
                          MessageMarkNotificationAsRead(
                            notificationId: notifications[index].id,
                          ),
                        );
                    // TODO: 根据通知类型跳转到相应页面
                  },
                );
              },
            ),
          );
      },
    );
  }
}
