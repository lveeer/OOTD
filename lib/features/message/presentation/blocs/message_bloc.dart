import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../shared/models/message.dart' show Message, SystemNotification;
import '../../../../shared/services/websocket_service.dart';
import '../../domain/usecases/get_conversations.dart';
import '../../domain/usecases/get_notifications.dart';
import '../../domain/usecases/mark_as_read.dart';
import '../../domain/usecases/mark_notification_as_read.dart';
import 'message_event.dart';
import 'message_state.dart';

/// 消息 BLoC
@injectable
class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final GetConversations getConversations;
  final GetNotifications getNotifications;
  final MarkConversationAsRead markConversationAsRead;
  final MarkNotificationAsRead markNotificationAsRead;
  final WebSocketService _webSocketService;

  int _currentTabIndex = 0; // 0: 会话列表, 1: 通知列表

  // WebSocket 订阅
  StreamSubscription<SystemNotification>? _notificationSubscription;
  StreamSubscription<Message>? _messageSubscription;

  MessageBloc({
    required this.getConversations,
    required this.getNotifications,
    required this.markConversationAsRead,
    required this.markNotificationAsRead,
    required WebSocketService webSocketService,
  })  : _webSocketService = webSocketService,
        super(const MessageInitial()) {
    on<MessageFetchConversationsRequested>(_onFetchConversations);
    on<MessageFetchNotificationsRequested>(_onFetchNotifications);
    on<MessageTabChanged>(_onTabChanged);
    on<MessageMarkAsRead>(_onMarkAsRead);
    on<MessageMarkNotificationAsRead>(_onMarkNotificationAsRead);
    on<MessageRefreshRequested>(_onRefresh);
    on<MessageReceivedFromWebSocket>(_onMessageReceivedFromWebSocket);
    on<NotificationReceivedFromWebSocket>(_onNotificationReceivedFromWebSocket);

    // 订阅 WebSocket 流
    _subscribeToWebSocket();
  }

  Future<void> _onFetchConversations(
    MessageFetchConversationsRequested event,
    Emitter<MessageState> emit,
  ) async {
    emit(const MessageLoading());

    final result = await getConversations(
      const GetConversationsParams(),
    );

    result.fold(
      (failure) => emit(MessageError(message: failure.message)),
      (conversations) {
        // 计算未读数量
        final unreadCount = conversations.fold<int>(
          0,
          (sum, conv) => sum + conv.unreadCount,
        );
        emit(MessageConversationsLoaded(
          conversations: conversations,
          unreadCount: unreadCount,
        ));
      },
    );
  }

  Future<void> _onFetchNotifications(
    MessageFetchNotificationsRequested event,
    Emitter<MessageState> emit,
  ) async {
    emit(const MessageLoading());

    final result = await getNotifications(
      const GetNotificationsParams(),
    );

    result.fold(
      (failure) => emit(MessageError(message: failure.message)),
      (notifications) {
        // 计算未读数量
        final unreadCount = notifications.where((n) => !n.isRead).length;
        emit(MessageNotificationsLoaded(
          notifications: notifications,
          unreadCount: unreadCount,
        ));
      },
    );
  }

  Future<void> _onTabChanged(
    MessageTabChanged event,
    Emitter<MessageState> emit,
  ) async {
    _currentTabIndex = event.tabIndex;

    if (event.tabIndex == 0) {
      // 切换到会话列表
      add(const MessageFetchConversationsRequested());
    } else {
      // 切换到通知列表
      add(const MessageFetchNotificationsRequested());
    }
  }

  Future<void> _onMarkAsRead(
    MessageMarkAsRead event,
    Emitter<MessageState> emit,
  ) async {
    if (state is MessageConversationsLoaded) {
      final currentState = state as MessageConversationsLoaded;
      final updatedConversations = currentState.conversations.map((conv) {
        if (conv.id == event.conversationId) {
          return conv.copyWith(unreadCount: 0);
        }
        return conv;
      }).toList();

      final newUnreadCount = updatedConversations.fold<int>(
        0,
        (sum, conv) => sum + conv.unreadCount,
      );

      emit(currentState.copyWith(
        conversations: updatedConversations,
        unreadCount: newUnreadCount,
      ));

      // 调用标记已读接口
      await markConversationAsRead(
        MarkConversationAsReadParams(conversationId: event.conversationId),
      );
    }
  }

  Future<void> _onMarkNotificationAsRead(
    MessageMarkNotificationAsRead event,
    Emitter<MessageState> emit,
  ) async {
    if (state is MessageNotificationsLoaded) {
      final currentState = state as MessageNotificationsLoaded;
      final updatedNotifications = currentState.notifications.map((notif) {
        if (notif.id == event.notificationId) {
          return notif.copyWith(isRead: true);
        }
        return notif;
      }).toList();

      final newUnreadCount =
          updatedNotifications.where((n) => !n.isRead).length;

      emit(currentState.copyWith(
        notifications: updatedNotifications,
        unreadCount: newUnreadCount,
      ));

      // 调用标记已读接口 - notificationId 是 int 类型
      final notificationIdInt = int.tryParse(event.notificationId) ?? 0;
      await markNotificationAsRead(notificationId: notificationIdInt);
    }
  }

  Future<void> _onRefresh(
    MessageRefreshRequested event,
    Emitter<MessageState> emit,
  ) async {
    if (_currentTabIndex == 0) {
      add(const MessageFetchConversationsRequested());
    } else {
      add(const MessageFetchNotificationsRequested());
    }
  }

  // ============ WebSocket 集成 ============

  /// 订阅 WebSocket 流
  void _subscribeToWebSocket() {
    // 订阅新消息（更新会话列表）
    _messageSubscription = _webSocketService.messageStream.listen(
      (message) {
        add(MessageReceivedFromWebSocket(message));
      },
    );

    // 订阅系统通知
    _notificationSubscription = _webSocketService.notificationStream.listen(
      (notification) {
        add(NotificationReceivedFromWebSocket(notification));
      },
    );
  }

  /// 处理从 WebSocket 收到的新消息
  Future<void> _onMessageReceivedFromWebSocket(
    MessageReceivedFromWebSocket event,
    Emitter<MessageState> emit,
  ) async {
    // 如果当前是会话列表状态，刷新会话列表
    if (state is MessageConversationsLoaded) {
      add(const MessageFetchConversationsRequested());
    }
  }

  /// 处理从 WebSocket 收到的系统通知
  Future<void> _onNotificationReceivedFromWebSocket(
    NotificationReceivedFromWebSocket event,
    Emitter<MessageState> emit,
  ) async {
    // 如果当前是通知列表状态，刷新通知列表
    if (state is MessageNotificationsLoaded) {
      add(const MessageFetchNotificationsRequested());
    }
  }

  @override
  Future<void> close() async {
    await _notificationSubscription?.cancel();
    await _messageSubscription?.cancel();
    return super.close();
  }
}
