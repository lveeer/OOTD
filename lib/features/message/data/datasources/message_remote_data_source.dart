import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_service.dart';
import '../../../user_profile/domain/entities/user_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../../../shared/models/message.dart';

/// 消息远程数据源实现
/// 使用 REST API 接口实现聊天功能
@injectable
class MessageRemoteDataSource {
  final ApiService _apiService;

  MessageRemoteDataSource(this._apiService);

  /// 获取会话列表
  Future<List<ConversationEntity>> getConversations({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.conversations,
        queryParameters: {'page': page, 'size': size},
        parser: (data) => data,
      );

      final conversationsData = response['conversations'] as List;
      return conversationsData.map((json) {
        final participant = json['participant'];
        final lastMessageData = json['last_message'];

        return ConversationEntity(
          id: json['id'] as String,
          otherUserId: participant['id'] as String,
          otherUserName: participant['nickname'] as String,
          otherUserAvatar: participant['avatar'] as String?,
          lastMessage: lastMessageData != null
              ? MessageEntity(
                  id: lastMessageData['id'].toString(),
                  conversationId: json['id'] as String,
                  senderId: lastMessageData['sender_id']?.toString() ?? '',
                  content: lastMessageData['content'] as String? ?? '',
                  type: _parseMessageType(lastMessageData['type']),
                  createdAt: DateTime.parse(lastMessageData['created_at']),
                  isRead: false,
                  isRecalled: lastMessageData['is_recalled'] as bool? ?? false,
                )
              : null,
          unreadCount: json['unread_count'] as int? ?? 0,
          updatedAt: DateTime.parse(json['updated_at']),
          isPinned: json['is_pinned'] as bool? ?? false,
        );
      }).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 创建会话
  Future<ConversationEntity> createConversation({
    required String otherUserId,
  }) async {
    try {
      final response = await _apiService.post(
        ApiEndpoints.conversations,
        queryParameters: {'other_user_id': otherUserId},
        parser: (data) => data,
      );

      final participant = response['participant'];
      return ConversationEntity(
        id: response['id'] as String,
        otherUserId: participant['id'] as String,
        otherUserName: participant['nickname'] as String,
        otherUserAvatar: participant['avatar'] as String?,
        lastMessage: null,
        unreadCount: 0,
        updatedAt: DateTime.now(),
        isPinned: false,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 获取会话详情
  Future<ConversationEntity> getConversationDetail({
    required String conversationId,
  }) async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.conversation(conversationId),
        parser: (data) => data,
      );

      final participant = response['participant'];
      final lastMessageData = response['last_message'];

      return ConversationEntity(
        id: response['id'] as String,
        otherUserId: participant['id'] as String,
        otherUserName: participant['nickname'] as String,
        otherUserAvatar: participant['avatar'] as String?,
        lastMessage: lastMessageData != null
            ? MessageEntity(
                id: lastMessageData['id'].toString(),
                conversationId: response['id'] as String,
                senderId: lastMessageData['sender_id']?.toString() ?? '',
                content: lastMessageData['content'] as String? ?? '',
                type: _parseMessageType(lastMessageData['type']),
                createdAt: DateTime.parse(lastMessageData['created_at']),
                isRead: false,
                isRecalled: lastMessageData['is_recalled'] as bool? ?? false,
              )
            : null,
        unreadCount: response['unread_count'] as int? ?? 0,
        updatedAt: DateTime.parse(response['updated_at']),
        isPinned: response['is_pinned'] as bool? ?? false,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 删除会话
  Future<void> deleteConversation({
    required String conversationId,
  }) async {
    try {
      await _apiService.deleteNoData(
        ApiEndpoints.conversation(conversationId),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 获取会话消息列表
  Future<List<MessageEntity>> getMessages({
    required String conversationId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.conversationMessages(conversationId),
        queryParameters: {'page': page, 'size': size},
        parser: (data) => data,
      );

      final messagesData = response['messages'] as List;
      return messagesData.map((json) {
        return MessageEntity(
          id: json['id'].toString(),
          conversationId: json['conversation_id'] as String,
          senderId: json['sender_id'].toString(),
          content: json['content'] as String? ?? '',
          type: _parseMessageType(json['type']),
          createdAt: DateTime.parse(json['created_at']),
          isRead: json['is_read'] as bool? ?? false,
          isRecalled: json['is_recalled'] as bool? ?? false,
          metadata: json['metadata'] as Map<String, dynamic>?,
        );
      }).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 发送消息
  Future<MessageEntity> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final requestBody = {
        'conversation_id': conversationId,
        'content': content,
        'type': type.name,
        if (metadata != null) 'metadata': metadata,
      };

      final response = await _apiService.post(
        ApiEndpoints.conversationMessages(conversationId),
        data: requestBody,
        parser: (data) => data,
      );

      return MessageEntity(
        id: response['id'].toString(),
        conversationId: response['conversation_id'] as String,
        senderId: response['sender_id'].toString(),
        content: response['content'] as String? ?? '',
        type: _parseMessageType(response['type']),
        createdAt: DateTime.parse(response['created_at']),
        isRead: response['is_read'] as bool? ?? false,
        isRecalled: response['is_recalled'] as bool? ?? false,
        metadata: response['metadata'] as Map<String, dynamic>?,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 撤回消息
  Future<void> recallMessage({
    required int messageId,
  }) async {
    try {
      await _apiService.deleteNoData(
        ApiEndpoints.message(messageId),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 置顶/取消置顶会话
  Future<ConversationEntity> pinConversation({
    required String conversationId,
    required bool isPinned,
  }) async {
    try {
      final response = await _apiService.post(
        ApiEndpoints.pinConversation(conversationId),
        data: {'is_pinned': isPinned},
        parser: (data) => data,
      );

      final participant = response['participant'];
      final lastMessageData = response['last_message'];

      return ConversationEntity(
        id: response['id'] as String,
        otherUserId: participant['id'] as String,
        otherUserName: participant['nickname'] as String,
        otherUserAvatar: participant['avatar'] as String?,
        lastMessage: lastMessageData != null
            ? MessageEntity(
                id: lastMessageData['id'].toString(),
                conversationId: response['id'] as String,
                senderId: lastMessageData['sender_id']?.toString() ?? '',
                content: lastMessageData['content'] as String? ?? '',
                type: _parseMessageType(lastMessageData['type']),
                createdAt: DateTime.parse(lastMessageData['created_at']),
                isRead: false,
              )
            : null,
        unreadCount: response['unread_count'] as int? ?? 0,
        updatedAt: DateTime.parse(response['updated_at']),
        isPinned: response['is_pinned'] as bool? ?? false,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 标记会话已读
  Future<void> markConversationAsRead({
    required String conversationId,
  }) async {
    try {
      await _apiService.postNoData(
        ApiEndpoints.markConversationRead(conversationId),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 解析消息类型
  MessageType _parseMessageType(dynamic type) {
    if (type == null) return MessageType.text;
    final typeStr = type.toString().toLowerCase();
    switch (typeStr) {
      case 'image':
        return MessageType.image;
      case 'system':
        return MessageType.system;
      default:
        return MessageType.text;
    }
  }
}