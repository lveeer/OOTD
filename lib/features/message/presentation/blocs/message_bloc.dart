import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/message.dart' show Message, SystemNotification, NotificationType;
import '../../../../shared/services/notification_service.dart';
import '../../../../shared/services/websocket_service.dart';
import '../../domain/entities/message_entity.dart' show MessageEntity, ConversationEntity, NotificationEntity;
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
  final NotificationService _notificationService;

  int _currentTabIndex = 0; // 0: 会话列表, 1: 通知列表

  // WebSocket 订阅
  StreamSubscription<SystemNotification>? _notificationSubscription;
  StreamSubscription<Message>? _messageSubscription;

  // 缓存未处理的消息（当状态未准备好时）
  final List<Message> _pendingMessages = [];
  final List<SystemNotification> _pendingNotifications = [];

  MessageBloc({
    required this.getConversations,
    required this.getNotifications,
    required this.markConversationAsRead,
    required this.markNotificationAsRead,
    required WebSocketService webSocketService,
    required NotificationService notificationService,
  })  : _webSocketService = webSocketService,
        _notificationService = notificationService,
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

          await result.fold(
          (failure) async => emit(MessageError(message: failure.message)),
          (conversations) async {
            // 计算未读数量
            final unreadCount = conversations.fold<int>(
              0,
              (sum, conv) => sum + conv.unreadCount,
            );
    
            // 先清空缓存，避免重复处理
            final pendingMessagesCopy = List<Message>.from(_pendingMessages);
            _pendingMessages.clear();
    
            // 保留当前的未读通知数（如果之前是 MessageConversationsLoaded 状态）
            final currentUnreadNotificationCount = state is MessageConversationsLoaded
                ? (state as MessageConversationsLoaded).unreadNotificationCount
                : 0;
    
            emit(MessageConversationsLoaded(
              conversations: conversations,
              unreadCount: unreadCount,
              unreadNotificationCount: currentUnreadNotificationCount,
            ));
    
            // 处理缓存的待处理消息
            if (pendingMessagesCopy.isNotEmpty) {
              AppLogger.info('处理 ${pendingMessagesCopy.length} 条缓存的消息', tag: 'MessageBloc');
              for (final message in pendingMessagesCopy) {
                add(MessageReceivedFromWebSocket(message));
              }
            }
          },
        );  }

  Future<void> _onFetchNotifications(
    MessageFetchNotificationsRequested event,
    Emitter<MessageState> emit,
  ) async {
    emit(const MessageLoading());

    final result = await getNotifications(
      const GetNotificationsParams(),
    );

    await result.fold(
      (failure) async => emit(MessageError(message: failure.message)),
      (notifications) async {
        // 计算未读数量
        final unreadCount = notifications.where((n) => !n.isRead).length;

        // 先清空缓存，避免重复处理
        final pendingNotificationsCopy = List<SystemNotification>.from(_pendingNotifications);
        _pendingNotifications.clear();

        emit(MessageNotificationsLoaded(
          notifications: notifications,
          unreadCount: unreadCount,
        ));

        // 处理缓存的待处理通知
        if (pendingNotificationsCopy.isNotEmpty) {
          AppLogger.info('处理 ${pendingNotificationsCopy.length} 条缓存的通知', tag: 'MessageBloc');
          for (final notification in pendingNotificationsCopy) {
            add(NotificationReceivedFromWebSocket(notification));
          }
        }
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
      // 切换到通知列表，重置未读通知计数
      // 只有当当前是 MessageConversationsLoaded 状态时才更新
      if (state is MessageConversationsLoaded) {
        final currentState = state as MessageConversationsLoaded;
        emit(currentState.copyWith(unreadNotificationCount: 0));
        AppLogger.info('切换到通知标签页，重置未读通知计数', tag: 'MessageBloc');
      }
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
    // 调用标记已读接口 - notificationId 是 int 类型
    final notificationIdInt = int.tryParse(event.notificationId) ?? 0;
    await markNotificationAsRead(notificationId: notificationIdInt);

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
    AppLogger.info('╔═══════════════════════════════════════════════════╗', tag: 'MessageBloc');
    AppLogger.info('║  开始订阅 WebSocket 流                              ║', tag: 'MessageBloc');
    AppLogger.info('║  WebSocket 连接状态: ${_webSocketService.isConnected}    ║', tag: 'MessageBloc');
    AppLogger.info('╚═══════════════════════════════════════════════════╝', tag: 'MessageBloc');
    
    // 取消之前的订阅（如果有）
    _messageSubscription?.cancel();
    _notificationSubscription?.cancel();
    
    // 订阅新消息（更新会话列表）
    _messageSubscription = _webSocketService.messageStream.listen(
      (message) {
        AppLogger.info('📥 MessageBloc 收到 WebSocket 消息: ${message.id}', tag: 'MessageBloc');
        add(MessageReceivedFromWebSocket(message));
      },
      onError: (error) {
        AppLogger.error('❌ MessageBloc 消息流错误', tag: 'MessageBloc', error: error);
      },
      onDone: () {
        AppLogger.warning('⚠️ MessageBloc 消息流已关闭', tag: 'MessageBloc');
      },
    );
    AppLogger.info('✅ 已订阅 messageStream', tag: 'MessageBloc');

    // 订阅系统通知
    _notificationSubscription = _webSocketService.notificationStream.listen(
      (notification) {
        AppLogger.info('📥 MessageBloc 收到 WebSocket 通知: ${notification.id}', tag: 'MessageBloc');
        add(NotificationReceivedFromWebSocket(notification));
      },
      onError: (error) {
        AppLogger.error('❌ MessageBloc 通知流错误', tag: 'MessageBloc', error: error);
      },
      onDone: () {
        AppLogger.warning('⚠️ MessageBloc 通知流已关闭', tag: 'MessageBloc');
      },
    );
    AppLogger.info('✅ 已订阅 notificationStream', tag: 'MessageBloc');
    AppLogger.info('╔═══════════════════════════════════════════════════╗', tag: 'MessageBloc');
    AppLogger.info('║  WebSocket 流订阅完成                             ║', tag: 'MessageBloc');
    AppLogger.info('╚═══════════════════════════════════════════════════╝', tag: 'MessageBloc');
  }
  
  /// 重新订阅 WebSocket 流（在 WebSocket 重连后调用）
  void resubscribeToWebSocket() {
    AppLogger.info('🔄 重新订阅 WebSocket 流', tag: 'MessageBloc');
    _subscribeToWebSocket();
  }

  /// 处理从 WebSocket 收到的新消息
  Future<void> _onMessageReceivedFromWebSocket(
    MessageReceivedFromWebSocket event,
    Emitter<MessageState> emit,
  ) async {
    final message = event.message;

    AppLogger.info('收到 WebSocket 消息: ${message.id}, 当前状态: ${state.runtimeType}', tag: 'MessageBloc');

    // 显示本地通知
    await _notificationService.showMessageNotification(
      title: '新消息',
      body: message.content,
      payload: 'conversation:${message.conversationId}',
    );

    // 如果状态不是 MessageConversationsLoaded，缓存消息，等待用户切换到会话列表时再处理
    if (state is! MessageConversationsLoaded) {
      AppLogger.info('状态未准备好，缓存消息', tag: 'MessageBloc');
      // 避免重复缓存相同消息
      if (!_pendingMessages.any((m) => m.id == message.id)) {
        _pendingMessages.add(message);
      }
      return;
    }

    final currentState = state as MessageConversationsLoaded;

    // 查找是否已存在该会话
    final existingConvIndex = currentState.conversations.indexWhere(
      (conv) => conv.id == message.conversationId,
    );

    List<ConversationEntity> updatedConversations;

    if (existingConvIndex >= 0) {
      // 更新已有会话
      updatedConversations = List.from(currentState.conversations);
      final existingConv = updatedConversations[existingConvIndex];

      // 将 Message 转换为 MessageEntity
      final messageEntity = MessageEntity(
        id: message.id,
        conversationId: message.conversationId,
        senderId: message.senderId,
        content: message.content,
        type: message.type,
        createdAt: message.createdAt,
        isRead: message.isRead,
        isRecalled: message.isRecalled,
        metadata: message.metadata,
      );

      updatedConversations[existingConvIndex] = existingConv.copyWith(
        lastMessage: messageEntity,
        unreadCount: existingConv.unreadCount + 1,
        updatedAt: message.createdAt,
      );
    } else {
      // 新会话，需要重新获取会话列表（因为缺少对方用户信息）
      add(const MessageFetchConversationsRequested());
      return;
    }

    // 按时间排序（最新的在前）
    updatedConversations.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    // 计算新的未读总数
    final newUnreadCount = updatedConversations.fold<int>(
      0,
      (sum, conv) => sum + conv.unreadCount,
    );

    emit(currentState.copyWith(
      conversations: updatedConversations,
      unreadCount: newUnreadCount,
    ));
    AppLogger.info('消息已更新到会话列表', tag: 'MessageBloc');
  }

  /// 处理从 WebSocket 收到的系统通知
  Future<void> _onNotificationReceivedFromWebSocket(
    NotificationReceivedFromWebSocket event,
    Emitter<MessageState> emit,
  ) async {
    final notification = event.notification;

    AppLogger.info('收到 WebSocket 通知: ${notification.id}, 当前状态: ${state.runtimeType}', tag: 'MessageBloc');

    // 显示本地通知
    await _notificationService.showSystemNotification(
      title: notification.title.isNotEmpty ? notification.title : '新通知',
      body: notification.content,
      payload: 'notification:${notification.id}',
    );

    // 将 SystemNotification 类型映射为 NotificationEntity 类型
    final notificationType = _mapNotificationType(notification.type.name);

    // 将新通知转换为 NotificationEntity
    final newNotification = NotificationEntity(
      id: notification.id.toString(),
      type: notificationType,
      title: notification.title,
      content: notification.content,
      actorId: notification.actor?.id,
      actorName: notification.actor?.nickname,
      actorAvatar: notification.actor?.avatar,
      postId: notification.postId,
      amount: notification.amount,
      createdAt: notification.createdAt,
      isRead: false,
    );

    // 如果当前在通知标签页，直接更新通知列表
    if (state is MessageNotificationsLoaded) {
      final currentState = state as MessageNotificationsLoaded;
      
      final updatedNotifications = [
        newNotification,
        ...currentState.notifications,
      ];

      emit(currentState.copyWith(
        notifications: updatedNotifications,
        unreadCount: currentState.unreadCount + 1,
      ));
      AppLogger.info('通知已更新到列表（当前在通知标签页）', tag: 'MessageBloc');
    } 
    // 如果当前在会话标签页，更新未读通知计数并保存最新通知
    else if (state is MessageConversationsLoaded) {
      final currentState = state as MessageConversationsLoaded;
      
      emit(currentState.copyWith(
        unreadNotificationCount: currentState.unreadNotificationCount + 1,
        latestNotification: newNotification,
      ));
      AppLogger.info('未读通知计数已更新（当前在会话标签页）', tag: 'MessageBloc');
    }
    // 其他状态，缓存通知
    else {
      AppLogger.info('状态未准备好，缓存通知', tag: 'MessageBloc');
      // 避免重复缓存相同通知
      if (!_pendingNotifications.any((n) => n.id == notification.id)) {
        _pendingNotifications.add(notification);
      }
    }
  }

  /// 将共享模型的 NotificationType 映射为领域实体的 NotificationType
  NotificationType _mapNotificationType(String type) {
    switch (type) {
      case 'like':
        return NotificationType.like;
      case 'comment':
        return NotificationType.comment;
      case 'follow':
        return NotificationType.follow;
      case 'commission':
        return NotificationType.commission;
      case 'system':
        return NotificationType.system;
      default:
        return NotificationType.system;
    }
  }

  @override
  Future<void> close() async {
    await _notificationSubscription?.cancel();
    await _messageSubscription?.cancel();
    return super.close();
  }
}
