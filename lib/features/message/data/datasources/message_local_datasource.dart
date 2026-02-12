import 'dart:async';
import 'package:injectable/injectable.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/message.dart';
import '../../../../shared/services/websocket_service.dart';
import '../../domain/entities/message_entity.dart';

/// 消息本地数据源接口
abstract class MessageLocalDataSource {
  /// 获取会话列表
  Future<List<ConversationEntity>> getConversations();

  /// 获取系统通知列表
  Future<List<NotificationEntity>> getNotifications();

  /// 获取会话消息列表
  Future<List<MessageEntity>> getMessages({
    required String conversationId,
    int limit = 20,
  });

  /// 发送消息
  Future<MessageEntity> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  });

  /// 连接 WebSocket
  Future<void> connectWebSocket();

  /// 断开 WebSocket 连接
  Future<void> disconnectWebSocket();

  /// 获取 WebSocket 消息流
  Stream<Message> getMessageStream();

  /// 获取 WebSocket 连接状态流
  Stream<bool> getConnectionStream();

  /// 检查 WebSocket 是否已连接
  bool isConnected();
}

/// 消息本地数据源实现
/// 使用 WebSocket 实现实时消息功能
@Injectable(as: MessageLocalDataSource)
class MessageLocalDataSourceImpl implements MessageLocalDataSource {
  final WebSocketService _webSocketService;
  final SecureStorageHelper _secureStorageHelper;

  // 缓存已接收/发送的消息（用于实时获取历史消息）
  final Map<String, List<MessageEntity>> _messagesCache = {};
  // 缓存会话列表
  final List<ConversationEntity> _conversationsCache = [];
  // 缓存通知列表
  final List<NotificationEntity> _notificationsCache = [];

  // 消息流控制器
  final StreamController<Message> _messageController =
      StreamController.broadcast();

  MessageLocalDataSourceImpl({
    required WebSocketService webSocketService,
    required SecureStorageHelper secureStorageHelper,
  })  : _webSocketService = webSocketService,
        _secureStorageHelper = secureStorageHelper {
    // 初始化消息监听器 - 订阅 WebSocket 消息流
    _webSocketService.messageStream.listen((message) {
      _handleIncomingMessage(message);
      _messageController.add(message);
    });
  }

  /// 处理接收到的消息
  void _handleIncomingMessage(Message message) {
    AppLogger.info('Received message via WebSocket: ${message.id}',
        tag: 'MessageLocalDataSource');

    // 添加到消息缓存
    if (!_messagesCache.containsKey(message.conversationId)) {
      _messagesCache[message.conversationId] = [];
    }
    _messagesCache[message.conversationId]!.add(
      MessageEntity(
        id: message.id,
        conversationId: message.conversationId,
        senderId: message.senderId,
        content: message.content,
        type: message.type,
        createdAt: message.createdAt,
        isRead: message.isRead,
        isRecalled: message.isRecalled,
        metadata: message.metadata,
      ),
    );
  }

  @override
  Future<List<ConversationEntity>> getConversations() async {
    // 返回缓存的会话列表
    // 注意：会话列表实际由 MessageRemoteDataSource 通过 REST API 获取
    // WebSocket 只负责实时更新
    return List.from(_conversationsCache);
  }

  @override
  Future<List<MessageEntity>> getMessages({
    required String conversationId,
    int limit = 20,
  }) async {
    // 从缓存返回指定会话的消息
    final messages = _messagesCache[conversationId] ?? [];
    // 返回最近的 limit 条消息，按创建时间倒序排列
    final sortedMessages = messages
        .where((msg) => msg.conversationId == conversationId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedMessages.take(limit).toList();
  }

  @override
  Future<MessageEntity> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  }) async {
    // 确保 WebSocket 已连接
    if (!_webSocketService.isConnected) {
      await connectWebSocket();
    }

    // 创建消息实体
    final message = Message(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: (await _secureStorageHelper.getUserId()) ?? '',
      content: content,
      type: type,
      createdAt: DateTime.now(),
      isRead: false,
      metadata: metadata,
    );

    // 通过 WebSocket 发送消息
    await _webSocketService.sendMessage({
      'type': 'message',
      'to': conversationId,
      'content': {
        'id': message.id,
        'conversation_id': conversationId,
        'sender_id': message.senderId,
        'content': content,
        'type': type.name,
        'is_read': false,
        'created_at': message.createdAt.toIso8601String(),
        if (metadata != null) 'metadata': metadata,
      },
    });

    // 添加到缓存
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

    if (!_messagesCache.containsKey(conversationId)) {
      _messagesCache[conversationId] = [];
    }
    _messagesCache[conversationId]!.add(messageEntity);

    AppLogger.info('Message sent via WebSocket: ${message.id}',
        tag: 'MessageLocalDataSource');

    return messageEntity;
  }

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // 返回缓存的通知列表
    // 注意：通知列表实际由 NotificationRemoteDataSource 通过 REST API 获取
    // WebSocket 只负责实时更新
    return List.from(_notificationsCache);
  }

  @override
  Future<void> connectWebSocket() async {
    if (_webSocketService.isConnected) {
      AppLogger.info('WebSocket already connected',
          tag: 'MessageLocalDataSource');
      return;
    }

    try {
      final userId = await _secureStorageHelper.getUserId();
      final token = await _secureStorageHelper.getToken();

      if (userId == null || userId.isEmpty || token == null || token.isEmpty) {
        AppLogger.warning('Cannot connect WebSocket: missing credentials',
            tag: 'MessageLocalDataSource');
        return;
      }

      await _webSocketService.connect(userId: userId, token: token);
      AppLogger.info('WebSocket connected successfully',
          tag: 'MessageLocalDataSource');
    } catch (e) {
      AppLogger.error('Failed to connect WebSocket',
          tag: 'MessageLocalDataSource', error: e);
      rethrow;
    }
  }

  @override
  Future<void> disconnectWebSocket() async {
    await _webSocketService.disconnect();
    AppLogger.info('WebSocket disconnected', tag: 'MessageLocalDataSource');
  }

  @override
  Stream<Message> getMessageStream() {
    return _messageController.stream;
  }

  @override
  Stream<bool> getConnectionStream() {
    return _webSocketService.connectionStream;
  }

  @override
  bool isConnected() {
    return _webSocketService.isConnected;
  }

  /// 添加会话到缓存
  void addConversationToCache(ConversationEntity conversation) {
    // 移除已存在的会话
    _conversationsCache.removeWhere((c) => c.id == conversation.id);
    // 添加到开头（置顶优先，最近更新优先）
    if (conversation.isPinned) {
      _conversationsCache.insert(0, conversation);
    } else {
      // 找到第一个非置顶会话的位置
      int insertIndex = _conversationsCache.indexWhere((c) => !c.isPinned);
      if (insertIndex == -1) {
        insertIndex = _conversationsCache.length;
      }
      _conversationsCache.insert(insertIndex, conversation);
    }
  }

  /// 更新缓存中的会话未读数
  void updateConversationUnreadCount(
      String conversationId, int unreadCount) {
    final index =
        _conversationsCache.indexWhere((c) => c.id == conversationId);
    if (index != -1) {
      _conversationsCache[index] =
          _conversationsCache[index].copyWith(unreadCount: unreadCount);
    }
  }

  /// 添加通知到缓存
  void addNotificationToCache(NotificationEntity notification) {
    // 移除已存在的通知
    _notificationsCache.removeWhere((n) => n.id == notification.id);
    // 添加到开头
    _notificationsCache.insert(0, notification);
  }
}