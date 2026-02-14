import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/message.dart';
import '../models/user.dart';

/// WebSocket 消息类型
enum WebSocketMessageType {
  ping,
  pong,
  message,
  notification,
  typing,
  readReceipt,
  unknown,
}

/// WebSocket 消息包装器
class WebSocketMessage {
  final WebSocketMessageType type;
  final String? from;
  final String? to;
  final Map<String, dynamic> content;

  const WebSocketMessage({
    required this.type,
    this.from,
    this.to,
    required this.content,
  });

  factory WebSocketMessage.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type'] as String? ?? '';
    
    // 处理 content 可能是 JSON 字符串的情况
    var content = json['content'];
    if (content is String) {
      try {
        content = jsonDecode(content) as Map<String, dynamic>;
      } catch (e) {
        AppLogger.warning('Failed to parse content string: $content', tag: 'WebSocketService');
        content = {};
      }
    } else if (content is! Map<String, dynamic>) {
      content = {};
    }
    
    return WebSocketMessage(
      type: _parseType(typeStr),
      from: json['from'] as String?,
      to: json['to'] as String?,
      content: content as Map<String, dynamic>,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': _typeToString(type),
      if (from != null) 'from': from,
      if (to != null) 'to': to,
      'content': content,
    };
  }

  static WebSocketMessageType _parseType(String type) {
    switch (type) {
      case 'ping':
        return WebSocketMessageType.ping;
      case 'pong':
        return WebSocketMessageType.pong;
      case 'message':
        return WebSocketMessageType.message;
      case 'notification':
        return WebSocketMessageType.notification;
      case 'typing':
        return WebSocketMessageType.typing;
      case 'read_receipt':
        return WebSocketMessageType.readReceipt;
      default:
        return WebSocketMessageType.unknown;
    }
  }

  static String _typeToString(WebSocketMessageType type) {
    switch (type) {
      case WebSocketMessageType.ping:
        return 'ping';
      case WebSocketMessageType.pong:
        return 'pong';
      case WebSocketMessageType.message:
        return 'message';
      case WebSocketMessageType.notification:
        return 'notification';
      case WebSocketMessageType.typing:
        return 'typing';
      case WebSocketMessageType.readReceipt:
        return 'read_receipt';
      case WebSocketMessageType.unknown:
        return 'unknown';
    }
  }
}

/// 正在输入状态
class TypingStatus {
  final String conversationId;
  final String userId;
  final bool isTyping;

  const TypingStatus({
    required this.conversationId,
    required this.userId,
    required this.isTyping,
  });

  factory TypingStatus.fromJson(Map<String, dynamic> json) {
    return TypingStatus(
      conversationId: json['conversation_id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      isTyping: json['is_typing'] as bool? ?? false,
    );
  }
}

/// 已读回执
class ReadReceipt {
  final String conversationId;
  final String userId;

  const ReadReceipt({
    required this.conversationId,
    required this.userId,
  });

  factory ReadReceipt.fromJson(Map<String, dynamic> json) {
    return ReadReceipt(
      conversationId: json['conversation_id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
    );
  }
}

  /// WebSocket 服务
/// 
/// 根据 API 文档实现：
/// - 连接路径: /api/v1/ws
/// - 认证方式: JWT Token (Query 参数)
/// - 心跳间隔: 30 秒
/// - 消息类型: ping, pong, message, notification, typing, read_receipt
@singleton
class WebSocketService {
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  Timer? _heartbeatTimeoutTimer; // 心跳超时检测定时器

  // 心跳相关
  DateTime? _lastPongTime; // 最后一次收到 pong 的时间
  bool _waitingForPong = false; // 是否正在等待 pong 响应
  // 各种消息流控制器
  final StreamController<Message> _messageController =
      StreamController<Message>.broadcast();
  final StreamController<SystemNotification> _notificationController =
      StreamController<SystemNotification>.broadcast();
  final StreamController<TypingStatus> _typingController =
      StreamController<TypingStatus>.broadcast();
  final StreamController<ReadReceipt> _readReceiptController =
      StreamController<ReadReceipt>.broadcast();
  final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();

  bool _isConnected = false;
  String? _userId;
  String? _token;
  int _reconnectAttempts = 0;
  
  // 统计订阅者数量
  int get _messageListenerCount => _messageController.hasListener ? 1 : 0;
  int get _notificationListenerCount => _notificationController.hasListener ? 1 : 0;

  // ============ 公共流 ============

  /// 聊天消息流
  Stream<Message> get messageStream => _messageController.stream;

  /// 系统通知流
  Stream<SystemNotification> get notificationStream =>
      _notificationController.stream;

  /// 正在输入状态流
  Stream<TypingStatus> get typingStream => _typingController.stream;

  /// 已读回执流
  Stream<ReadReceipt> get readReceiptStream => _readReceiptController.stream;

  /// 连接状态流
  Stream<bool> get connectionStream => _connectionController.stream;

  /// 是否已连接
  bool get isConnected => _isConnected;

  // ============ 连接管理 ============

  /// 连接 WebSocket
  /// 
  /// 根据 API 文档，使用 Query 参数传递 Token:
  /// ws://host:port/api/v1/ws?token=YOUR_JWT_TOKEN
  Future<void> connect({
    required String userId,
    required String token,
  }) async {
    AppLogger.info('========== WebSocketService.connect() called ==========', tag: 'WebSocketService');
    AppLogger.info('userId: $userId', tag: 'WebSocketService');
    AppLogger.info('token length: ${token.length}', tag: 'WebSocketService');
    AppLogger.info('token preview: ${token.substring(0, token.length > 20 ? 20 : token.length)}...', tag: 'WebSocketService');
    
    if (_isConnected) {
      AppLogger.warning('WebSocket already connected, skipping', tag: 'WebSocketService');
      return;
    }

    // 如果已有连接，先断开
    if (_channel != null) {
      AppLogger.info('Cleaning up existing connection', tag: 'WebSocketService');
      await disconnect();
    }

    try {
      _userId = userId;
      _token = token;

      // 根据 API 文档构造 URL: /api/v1/ws?token=JWT_TOKEN
      final wsUrl = AppConstants.wsUrl;
      final wsPath = AppConstants.wsPath;
      final uri = Uri.parse('$wsUrl$wsPath')
          .replace(queryParameters: {'token': token});

      AppLogger.info('Connecting to WebSocket...', tag: 'WebSocketService');
      AppLogger.info('Base URL: $wsUrl', tag: 'WebSocketService');
      AppLogger.info('Path: $wsPath', tag: 'WebSocketService');
      AppLogger.info('Full URI (token hidden): ${uri.toString().replaceFirst(token, '***TOKEN***')}', tag: 'WebSocketService');

      // 创建 WebSocket 连接
      _channel = WebSocketChannel.connect(uri);
      AppLogger.info('WebSocketChannel created, waiting for connection to be ready...', tag: 'WebSocketService');

      // 等待连接就绪
      await _channel!.ready;
      AppLogger.info('WebSocket connection is ready', tag: 'WebSocketService');

      // 监听消息流
      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: (error) {
          AppLogger.error('WebSocket stream error', tag: 'WebSocketService', error: error);
          _onError(error);
        },
        onDone: () {
          AppLogger.info('WebSocket stream done', tag: 'WebSocketService');
          _onDone();
        },
        cancelOnError: false,
      );
      AppLogger.info('Stream subscription created', tag: 'WebSocketService');

      _isConnected = true;
      _reconnectAttempts = 0;
      _connectionController.add(true);
      _startHeartbeat();

      AppLogger.info('========== WebSocket connected successfully ==========', tag: 'WebSocketService');
      AppLogger.info('当前消息流订阅者数量: $_messageListenerCount', tag: 'WebSocketService');
      AppLogger.info('当前通知流订阅者数量: $_notificationListenerCount', tag: 'WebSocketService');
    } catch (e, stackTrace) {
      AppLogger.error('========== Failed to connect WebSocket ==========',
          tag: 'WebSocketService', error: e, stackTrace: stackTrace);
      _isConnected = false;
      _connectionController.add(false);
      throw ConnectionException(message: 'WebSocket 连接失败: $e');
    }
  }

  /// 断开连接
  Future<void> disconnect() async {
    if (!_isConnected && _channel == null) return;

    AppLogger.info('Disconnecting WebSocket...', tag: 'WebSocketService');

    _stopHeartbeat();
    _cancelReconnect();

    try {
      await _subscription?.cancel();
      _subscription = null;

      await _channel?.sink.close();
      _channel = null;

      _isConnected = false;
      _userId = null;
      _token = null;
      _reconnectAttempts = 0;

      _connectionController.add(false);
      AppLogger.info('WebSocket disconnected', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Error during disconnect',
          tag: 'WebSocketService', error: e);
    }
  }

  // ============ 消息处理 ============

  /// 处理接收到的消息
  void _onMessage(dynamic data) {
    // 强制打印，确保任何数据都能被看到
    debugPrint('=== WebSocket RAW DATA ===: $data');
    
    try {
      if (data is! String) {
        AppLogger.warning('❌ Received non-string data: $data',
            tag: 'WebSocketService');
        return;
      }

      AppLogger.info('═══════════════════════════════════════════════════', tag: 'WebSocketService');
      AppLogger.info('📩 收到 WebSocket 原始消息 (长度: ${data.length})', tag: 'WebSocketService');
      AppLogger.info('📄 内容: $data', tag: 'WebSocketService');
      AppLogger.info('📊 当前消息流订阅者: $_messageListenerCount, 通知流订阅者: $_notificationListenerCount', tag: 'WebSocketService');

      // 解析 JSON 消息
      final jsonData = jsonDecode(data) as Map<String, dynamic>;
      AppLogger.info('解析后的 JSON: $jsonData', tag: 'WebSocketService');
      
      final wsMessage = WebSocketMessage.fromJson(jsonData);
      AppLogger.info('消息类型: ${wsMessage.type}', tag: 'WebSocketService');

      switch (wsMessage.type) {
        case WebSocketMessageType.pong:
          _lastPongTime = DateTime.now();
          _waitingForPong = false;
          _heartbeatTimeoutTimer?.cancel();
          _heartbeatTimeoutTimer = null;
          AppLogger.info('💓 [Heartbeat] Pong received from server', tag: 'WebSocketService');
          break;

        case WebSocketMessageType.message:
          AppLogger.info('📨 消息类型: CHAT_MESSAGE', tag: 'WebSocketService');
          _handleChatMessage(wsMessage);
          break;

        case WebSocketMessageType.notification:
          AppLogger.info('🔔 消息类型: NOTIFICATION', tag: 'WebSocketService');
          _handleNotification(wsMessage);
          break;

        case WebSocketMessageType.typing:
          AppLogger.info('⌨️ 消息类型: TYPING', tag: 'WebSocketService');
          _handleTypingStatus(wsMessage);
          break;

        case WebSocketMessageType.readReceipt:
          AppLogger.info('👁️ 消息类型: READ_RECEIPT', tag: 'WebSocketService');
          _handleReadReceipt(wsMessage);
          break;

        case WebSocketMessageType.ping:
          AppLogger.info('💓 消息类型: PING', tag: 'WebSocketService');
          break;
        case WebSocketMessageType.unknown:
          AppLogger.warning('❓ 消息类型: UNKNOWN', tag: 'WebSocketService');
          break;
      }
      AppLogger.info('═══════════════════════════════════════════════════', tag: 'WebSocketService');
    } catch (e, stackTrace) {
      AppLogger.error('❌ Failed to parse message',
          tag: 'WebSocketService', error: e, stackTrace: stackTrace);
    }
  }

  /// 处理聊天消息
  void _handleChatMessage(WebSocketMessage wsMessage) {
    try {
      final content = wsMessage.content;
      AppLogger.info('📝 开始处理聊天消息...', tag: 'WebSocketService');
      AppLogger.info('   原始内容: $content', tag: 'WebSocketService');
      
      // 处理 id 字段可能是整数的情况
      final id = content['id']?.toString() ?? '';
      final conversationId = content['conversation_id']?.toString() ?? '';
      
      final message = Message(
        id: id,
        conversationId: conversationId,
        senderId: content['sender_id']?.toString() ?? wsMessage.from ?? '',
        content: content['content'] as String? ?? '',
        type: _parseMessageType(content['type'] as String?),
        createdAt: _parseDateTime(content['created_at']),
        isRead: content['is_read'] as bool? ?? false,
        isRecalled: content['is_recalled'] as bool? ?? false,
        metadata: content['metadata'] as Map<String, dynamic>?,
      );

      AppLogger.info('✅ 消息对象创建成功:', tag: 'WebSocketService');
      AppLogger.info('   ID: ${message.id}', tag: 'WebSocketService');
      AppLogger.info('   ConversationID: ${message.conversationId}', tag: 'WebSocketService');
      AppLogger.info('   SenderID: ${message.senderId}', tag: 'WebSocketService');
      AppLogger.info('   Content: ${message.content}', tag: 'WebSocketService');
      AppLogger.info('   Type: ${message.type}', tag: 'WebSocketService');
      AppLogger.info('📤 正在广播到 _messageController...', tag: 'WebSocketService');
      
      _messageController.add(message);
      
      AppLogger.info('✅ 消息广播完成! 监听者数量: $_messageListenerCount', tag: 'WebSocketService');
    } catch (e, stackTrace) {
      AppLogger.error('❌ Failed to handle chat message: $e',
          tag: 'WebSocketService', error: e, stackTrace: stackTrace);
    }
  }

  /// 处理系统通知
  void _handleNotification(WebSocketMessage wsMessage) {
    try {
      final content = wsMessage.content;
      AppLogger.info('🔔 开始处理系统通知...', tag: 'WebSocketService');
      AppLogger.info('   原始内容: $content', tag: 'WebSocketService');
      
      // 处理 id 字段可能是整数的情况
      final id = content['id']?.toString() ?? '';
      
      // 解析 actor 信息（如果存在）
      User? actor;
      final actorData = content['actor'] as Map<String, dynamic>?;
      if (actorData != null) {
        actor = User(
          id: actorData['id']?.toString() ?? '',
          nickname: actorData['nickname'] as String? ?? '',
          avatar: actorData['avatar'] as String?,
          createdAt: DateTime.now(),
        );
      }
      
      final notification = SystemNotification(
        id: id,
        type: _parseNotificationType(content['type'] as String?),
        title: content['title'] as String? ?? '',
        content: content['content'] as String? ?? '',
        actor: actor,
        postId: content['post_id']?.toString(),
        amount: content['amount']?.toString(),
        createdAt: _parseDateTime(content['created_at']),
        isRead: content['is_read'] as bool? ?? false,
      );

      AppLogger.info('✅ 通知对象创建成功:', tag: 'WebSocketService');
      AppLogger.info('   ID: ${notification.id}', tag: 'WebSocketService');
      AppLogger.info('   Type: ${notification.type}', tag: 'WebSocketService');
      AppLogger.info('   Title: ${notification.title}', tag: 'WebSocketService');
      AppLogger.info('   Content: ${notification.content}', tag: 'WebSocketService');
      AppLogger.info('   Actor: ${notification.actor?.nickname}', tag: 'WebSocketService');
      AppLogger.info('📤 正在广播到 _notificationController...', tag: 'WebSocketService');
      
      _notificationController.add(notification);
      
      AppLogger.info('✅ 通知广播完成! 监听者数量: $_notificationListenerCount', tag: 'WebSocketService');
    } catch (e, stackTrace) {
      AppLogger.error('❌ Failed to handle notification',
          tag: 'WebSocketService', error: e, stackTrace: stackTrace);
    }
  }

  /// 处理正在输入状态
  void _handleTypingStatus(WebSocketMessage wsMessage) {
    try {
      final typingStatus = TypingStatus.fromJson(wsMessage.content);
      _typingController.add(typingStatus);
      AppLogger.debug('Typing status received: ${typingStatus.userId}',
          tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to handle typing status',
          tag: 'WebSocketService', error: e);
    }
  }

  /// 处理已读回执
  void _handleReadReceipt(WebSocketMessage wsMessage) {
    try {
      final readReceipt = ReadReceipt.fromJson(wsMessage.content);
      _readReceiptController.add(readReceipt);
      AppLogger.debug('Read receipt received: ${readReceipt.userId}',
          tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to handle read receipt',
          tag: 'WebSocketService', error: e);
    }
  }

  // ============ 发送消息 ============

  /// 发送消息
  Future<void> sendMessage(Map<String, dynamic> message) async {
    if (!_isConnected || _channel == null) {
      throw ConnectionException(message: 'WebSocket 未连接');
    }

    try {
      final data = jsonEncode(message);
      _channel!.sink.add(data);
      AppLogger.debug('Message sent: $data', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to send message',
          tag: 'WebSocketService', error: e);
      throw UnknownException(message: '发送消息失败: $e');
    }
  }

  /// 发送心跳 (根据 API 文档: {"type": "ping"})
  void _sendPing() {
    AppLogger.info('[_sendPing] called - _isConnected: $_isConnected, _channel: ${_channel != null}', tag: 'WebSocketService');
    
    if (!_isConnected || _channel == null) {
      AppLogger.warning('Cannot send ping: WebSocket not connected (isConnected: $_isConnected, channel: ${_channel != null})', tag: 'WebSocketService');
      return;
    }

    // 如果上一个 ping 还没有收到 pong，说明连接可能已经断开
    if (_waitingForPong) {
      AppLogger.warning('Previous ping not responded, connection may be dead', tag: 'WebSocketService');
      _handleHeartbeatTimeout();
      return;
    }

    try {
      final pingMessage = WebSocketMessage(
        type: WebSocketMessageType.ping,
        content: {},
      );
      _channel!.sink.add(jsonEncode(pingMessage.toJson()));
      _waitingForPong = true;
      
      // 启动心跳超时检测（10秒内必须收到 pong）
      _heartbeatTimeoutTimer?.cancel();
      _heartbeatTimeoutTimer = Timer(
        const Duration(seconds: 10),
        _handleHeartbeatTimeout,
      );
      
      AppLogger.info('[Heartbeat] Ping sent successfully', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to send ping',
          tag: 'WebSocketService', error: e);
      _waitingForPong = false;
    }
  }

  /// 处理心跳超时
  void _handleHeartbeatTimeout() {
    AppLogger.error('Heartbeat timeout - no pong received within 10 seconds', 
        tag: 'WebSocketService');
    _waitingForPong = false;
    _heartbeatTimeoutTimer?.cancel();
    _heartbeatTimeoutTimer = null;
    
    // 标记连接为断开状态并触发重连
    if (_isConnected) {
      _isConnected = false;
      _connectionController.add(false);
      _stopHeartbeat();
      
      // 尝试重连
      if (_userId != null && _token != null) {
        _scheduleReconnect();
      }
    }
  }

  /// 发送正在输入状态
  Future<void> sendTypingStatus({
    required String conversationId,
    required String toUserId,
    required bool isTyping,
  }) async {
    final message = WebSocketMessage(
      type: WebSocketMessageType.typing,
      from: _userId,
      to: toUserId,
      content: {
        'conversation_id': conversationId,
        'user_id': _userId,
        'is_typing': isTyping,
      },
    );
    await sendMessage(message.toJson());
  }

  // ============ 心跳机制 ============

  /// 启动心跳 (根据 API 文档: 30 秒间隔)
  void _startHeartbeat() {
    _stopHeartbeat();
    _lastPongTime = DateTime.now(); // 初始化最后 pong 时间为当前时间
    _waitingForPong = false;
    
    AppLogger.info('Starting heartbeat timer with interval: ${AppConstants.wsHeartbeatInterval.inSeconds}s', tag: 'WebSocketService');
    
    _heartbeatTimer = Timer.periodic(
      AppConstants.wsHeartbeatInterval,
      (_) {
        AppLogger.info('[Heartbeat] Timer tick - calling _sendPing()', tag: 'WebSocketService');
        _sendPing();
      },
    );
    
    // 立即发送第一个 ping
    AppLogger.info('Sending initial ping immediately', tag: 'WebSocketService');
    _sendPing();
    
    AppLogger.info('Heartbeat started successfully', tag: 'WebSocketService');
  }

  /// 停止心跳
  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    _heartbeatTimeoutTimer?.cancel();
    _heartbeatTimeoutTimer = null;
    _waitingForPong = false;
  }

  // ============ 错误处理和重连 ============

  /// 处理错误
  void _onError(dynamic error) {
    AppLogger.error('WebSocket error', tag: 'WebSocketService', error: error);
    _isConnected = false;
    _connectionController.add(false);
  }

  /// 处理连接关闭
  void _onDone() {
    AppLogger.info('WebSocket connection closed', tag: 'WebSocketService');
    _isConnected = false;
    _connectionController.add(false);
    _stopHeartbeat();

    // 尝试重连
    if (_userId != null && _token != null) {
      _scheduleReconnect();
    }
  }

  /// 计划重连 (指数退避策略)
  void _scheduleReconnect() {
    if (_reconnectAttempts >= AppConstants.wsMaxReconnectAttempts) {
      AppLogger.error(
        'Max reconnect attempts reached, giving up',
        tag: 'WebSocketService',
      );
      return;
    }

    _reconnectAttempts++;

    // 指数退避: 3s, 6s, 12s, 24s... 最大 60s
    final delaySeconds = min(
      AppConstants.wsReconnectInterval.inSeconds * pow(2, _reconnectAttempts - 1),
      60,
    ).toInt();

    AppLogger.info(
      'Scheduling reconnect in ${delaySeconds}s (attempt $_reconnectAttempts/${AppConstants.wsMaxReconnectAttempts})',
      tag: 'WebSocketService',
    );

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () {
      _reconnect();
    });
  }

  /// 取消重连
  void _cancelReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  /// 执行重连
  Future<void> _reconnect() async {
    if (_isConnected || _userId == null || _token == null) return;

    AppLogger.info('Attempting to reconnect...', tag: 'WebSocketService');

    try {
      await connect(userId: _userId!, token: _token!);
    } catch (e) {
      AppLogger.error('Reconnect failed',
          tag: 'WebSocketService', error: e);
      _scheduleReconnect();
    }
  }

  // ============ 工具方法 ============

  MessageType _parseMessageType(String? type) {
    switch (type) {
      case 'image':
      case 'IMAGE':
        return MessageType.image;
      case 'system':
      case 'SYSTEM':
        return MessageType.system;
      case 'text':
      case 'TEXT':
      default:
        return MessageType.text;
    }
  }

  NotificationType _parseNotificationType(String? type) {
    switch (type) {
      case 'like':
        return NotificationType.like;
      case 'comment':
        return NotificationType.comment;
      case 'follow':
        return NotificationType.follow;
      case 'commission':
        return NotificationType.commission;
      case 'private_message':
      case 'message':
        // 私信通知也归类为系统通知，但标题和内容会显示具体消息内容
        return NotificationType.system;
      case 'system':
      default:
        return NotificationType.system;
    }
  }

  DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (_) {
        return DateTime.now();
      }
    }
    return DateTime.now();
  }

  /// 释放资源
  void dispose() {
    _heartbeatTimeoutTimer?.cancel();
    disconnect();
    _messageController.close();
    _notificationController.close();
    _typingController.close();
    _readReceiptController.close();
    _connectionController.close();
  }
}