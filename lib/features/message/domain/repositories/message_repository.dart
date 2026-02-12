import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../shared/models/message.dart';
import '../entities/message_entity.dart';

/// 消息仓库接口
abstract class MessageRepository {
  /// 获取会话列表
  Future<Either<Failure, List<ConversationEntity>>> getConversations({
    int page = 1,
    int size = 20,
  });

  /// 创建会话
  Future<Either<Failure, ConversationEntity>> createConversation({
    required String otherUserId,
  });

  /// 获取会话详情
  Future<Either<Failure, ConversationEntity>> getConversationDetail({
    required String conversationId,
  });

  /// 删除会话
  Future<Either<Failure, void>> deleteConversation({
    required String conversationId,
  });

  /// 置顶/取消置顶会话
  Future<Either<Failure, ConversationEntity>> pinConversation({
    required String conversationId,
    required bool isPinned,
  });

  /// 获取会话消息列表
  Future<Either<Failure, List<MessageEntity>>> getMessages({
    required String conversationId,
    int page = 1,
    int size = 20,
  });

  /// 发送消息
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  });

  /// 撤回消息
  Future<Either<Failure, void>> recallMessage({
    required int messageId,
  });

  /// 标记会话已读
  Future<Either<Failure, void>> markConversationAsRead({
    required String conversationId,
  });

  /// 获取系统通知列表
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    int page = 1,
    int size = 20,
    String? type,
  });

  /// 标记通知已读
  Future<Either<Failure, void>> markNotificationAsRead({
    required int notificationId,
  });

  /// 标记所有通知已读
  Future<Either<Failure, void>> markAllNotificationsAsRead();

  /// 获取未读消息总数
  Future<Either<Failure, int>> getUnreadCount();

  /// 获取未读通知总数
  Future<Either<Failure, int>> getNotificationUnreadCount();
}
