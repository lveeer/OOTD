import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/message.dart';
import '../../../../shared/services/websocket_service.dart';
import '../../domain/entities/message_entity.dart';

// ============ Events ============

abstract class WebSocketEvent {
  const WebSocketEvent();
}

/// 初始化 WebSocket 连接
class WebSocketConnectRequested extends WebSocketEvent {
  final String userId;
  final String token;

  const WebSocketConnectRequested({
    required this.userId,
    required this.token,
  });
}

/// 断开 WebSocket 连接
class WebSocketDisconnectRequested extends WebSocketEvent {
  const WebSocketDisconnectRequested();
}

/// WebSocket 连接状态变更
class WebSocketConnectionStatusChanged extends WebSocketEvent {
  final bool isConnected;

  const WebSocketConnectionStatusChanged(this.isConnected);
}

/// 收到新消息
class WebSocketMessageReceived extends WebSocketEvent {
  final MessageEntity message;

  const WebSocketMessageReceived(this.message);
}

/// 收到系统通知
class WebSocketNotificationReceived extends WebSocketEvent {
  final SystemNotification notification;

  const WebSocketNotificationReceived(this.notification);
}

/// 收到正在输入状态
class WebSocketTypingStatusReceived extends WebSocketEvent {
  final TypingStatus typingStatus;

  const WebSocketTypingStatusReceived(this.typingStatus);
}

/// 收到已读回执
class WebSocketReadReceiptReceived extends WebSocketEvent {
  final ReadReceipt readReceipt;

  const WebSocketReadReceiptReceived(this.readReceipt);
}

/// 发送正在输入状态
class WebSocketSendTypingStatus extends WebSocketEvent {
  final String conversationId;
  final String toUserId;
  final bool isTyping;

  const WebSocketSendTypingStatus({
    required this.conversationId,
    required this.toUserId,
    required this.isTyping,
  });
}

// ============ States ============

abstract class WebSocketState {
  const WebSocketState();
}

/// 初始状态
class WebSocketInitial extends WebSocketState {
  const WebSocketInitial();
}

/// 连接中
class WebSocketConnecting extends WebSocketState {
  const WebSocketConnecting();
}

/// 已连接
class WebSocketConnected extends WebSocketState {
  const WebSocketConnected();
}

/// 已断开
class WebSocketDisconnected extends WebSocketState {
  const WebSocketDisconnected();
}

/// 连接错误
class WebSocketError extends WebSocketState {
  final String message;

  const WebSocketError(this.message);
}

// ============ BLoC ============

/// WebSocket BLoC
/// 
/// 集中管理 WebSocket 连接和事件分发
@injectable
class WebSocketBloc extends Bloc<WebSocketEvent, WebSocketState> {
  final WebSocketService _webSocketService;

  // 订阅管理
  StreamSubscription<Message>? _messageSubscription;
  StreamSubscription<SystemNotification>? _notificationSubscription;
  StreamSubscription<TypingStatus>? _typingSubscription;
  StreamSubscription<ReadReceipt>? _readReceiptSubscription;
  StreamSubscription<bool>? _connectionSubscription;

  WebSocketBloc(this._webSocketService) : super(const WebSocketInitial()) {
    on<WebSocketConnectRequested>(_onConnectRequested);
    on<WebSocketDisconnectRequested>(_onDisconnectRequested);
    on<WebSocketConnectionStatusChanged>(_onConnectionStatusChanged);
    on<WebSocketMessageReceived>(_onMessageReceived);
    on<WebSocketNotificationReceived>(_onNotificationReceived);
    on<WebSocketTypingStatusReceived>(_onTypingStatusReceived);
    on<WebSocketReadReceiptReceived>(_onReadReceiptReceived);
    on<WebSocketSendTypingStatus>(_onSendTypingStatus);
  }

  Future<void> _onConnectRequested(
    WebSocketConnectRequested event,
    Emitter<WebSocketState> emit,
  ) async {
    emit(const WebSocketConnecting());

    try {
      // 取消之前的订阅
      await _cancelSubscriptions();

      // 连接 WebSocket
      await _webSocketService.connect(
        userId: event.userId,
        token: event.token,
      );

      // 订阅各种流
      _subscribeToStreams();

      emit(const WebSocketConnected());
    } catch (e, stackTrace) {
      AppLogger.error('WebSocketBloc: 连接失败', error: e, stackTrace: stackTrace);
      emit(WebSocketError('连接失败: $e'));
    }
  }

  Future<void> _onDisconnectRequested(
    WebSocketDisconnectRequested event,
    Emitter<WebSocketState> emit,
  ) async {
    await _cancelSubscriptions();
    await _webSocketService.disconnect();
    emit(const WebSocketDisconnected());
  }

  void _onConnectionStatusChanged(
    WebSocketConnectionStatusChanged event,
    Emitter<WebSocketState> emit,
  ) {
    if (event.isConnected) {
      emit(const WebSocketConnected());
    } else {
      emit(const WebSocketDisconnected());
    }
  }

  void _onMessageReceived(
    WebSocketMessageReceived event,
    Emitter<WebSocketState> emit,
  ) {
    // 消息事件会广播给监听器，不需要改变状态
  }

  void _onNotificationReceived(
    WebSocketNotificationReceived event,
    Emitter<WebSocketState> emit,
  ) {
    // 通知事件会广播给监听器，不需要改变状态
  }

  void _onTypingStatusReceived(
    WebSocketTypingStatusReceived event,
    Emitter<WebSocketState> emit,
  ) {
    // 输入状态事件会广播给监听器，不需要改变状态
  }

  void _onReadReceiptReceived(
    WebSocketReadReceiptReceived event,
    Emitter<WebSocketState> emit,
  ) {
    // 已读回执事件会广播给监听器，不需要改变状态
  }

  Future<void> _onSendTypingStatus(
    WebSocketSendTypingStatus event,
    Emitter<WebSocketState> emit,
  ) async {
    try {
      await _webSocketService.sendTypingStatus(
        conversationId: event.conversationId,
        toUserId: event.toUserId,
        isTyping: event.isTyping,
      );
    } catch (e) {
      // 发送失败不更改状态
    }
  }

  /// 订阅 WebSocket 流
  void _subscribeToStreams() {
    // 订阅连接状态
    _connectionSubscription = _webSocketService.connectionStream.listen(
      (isConnected) {
        add(WebSocketConnectionStatusChanged(isConnected));
      },
    );

    // 订阅聊天消息
    _messageSubscription = _webSocketService.messageStream.listen(
      (message) {
        add(WebSocketMessageReceived(_mapMessageToEntity(message)));
      },
    );

    // 订阅系统通知
    _notificationSubscription = _webSocketService.notificationStream.listen(
      (notification) {
        add(WebSocketNotificationReceived(notification));
      },
    );

    // 订阅输入状态
    _typingSubscription = _webSocketService.typingStream.listen(
      (typingStatus) {
        add(WebSocketTypingStatusReceived(typingStatus));
      },
    );

    // 订阅已读回执
    _readReceiptSubscription = _webSocketService.readReceiptStream.listen(
      (readReceipt) {
        add(WebSocketReadReceiptReceived(readReceipt));
      },
    );
  }

  /// 取消所有订阅
  Future<void> _cancelSubscriptions() async {
    await _messageSubscription?.cancel();
    await _notificationSubscription?.cancel();
    await _typingSubscription?.cancel();
    await _readReceiptSubscription?.cancel();
    await _connectionSubscription?.cancel();

    _messageSubscription = null;
    _notificationSubscription = null;
    _typingSubscription = null;
    _readReceiptSubscription = null;
    _connectionSubscription = null;
  }

  /// 将 Message 模型映射为 MessageEntity
  MessageEntity _mapMessageToEntity(Message message) {
    return MessageEntity(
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
  }

  @override
  Future<void> close() async {
    await _cancelSubscriptions();
    return super.close();
  }
}
