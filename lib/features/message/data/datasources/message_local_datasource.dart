import 'package:injectable/injectable.dart';
import '../../domain/entities/message_entity.dart';
import '../../../../shared/models/message.dart';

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
}

/// 消息本地数据源实现
/// 注意：当前返回空列表，等待 WebSocket 实现
@Injectable(as: MessageLocalDataSource)
class MessageLocalDataSourceImpl implements MessageLocalDataSource {
  // 缓存已发送的消息
  final Map<String, List<MessageEntity>> _messagesCache = {};

  MessageLocalDataSourceImpl();

  @override
  Future<List<ConversationEntity>> getConversations() async {
    // 等待 WebSocket 实现，暂时返回空列表
    await Future.delayed(const Duration(milliseconds: 100));
    return [];
  }

  @override
  Future<List<MessageEntity>> getMessages({
    required String conversationId,
    int limit = 20,
  }) async {
    // 等待 WebSocket 实现，暂时返回空列表
    await Future.delayed(const Duration(milliseconds: 100));
    return [];
  }

  @override
  Future<MessageEntity> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final message = MessageEntity(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: 'current_user',
      content: content,
      type: type,
      createdAt: DateTime.now(),
      isRead: false,
      metadata: metadata,
    );

    // 添加到缓存
    if (!_messagesCache.containsKey(conversationId)) {
      _messagesCache[conversationId] = [];
    }
    _messagesCache[conversationId]!.insert(0, message);

    return message;
  }

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // 等待 WebSocket 实现，暂时返回空列表
    await Future.delayed(const Duration(milliseconds: 100));
    return [];
  }
}