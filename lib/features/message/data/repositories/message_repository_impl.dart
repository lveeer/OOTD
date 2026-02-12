import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../shared/models/message.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/message_remote_data_source.dart';
import '../datasources/notification_remote_data_source.dart';

/// 消息仓库实现
/// 使用远程数据源接入线上 API
@Injectable(as: MessageRepository)
class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource messageRemoteDataSource;
  final NotificationRemoteDataSource notificationRemoteDataSource;

  MessageRepositoryImpl({
    required this.messageRemoteDataSource,
    required this.notificationRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<ConversationEntity>>> getConversations({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final conversations = await messageRemoteDataSource.getConversations(
        page: page,
        size: size,
      );
      return Right(conversations);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConversationEntity>> createConversation({
    required String otherUserId,
  }) async {
    try {
      final conversation = await messageRemoteDataSource.createConversation(
        otherUserId: otherUserId,
      );
      return Right(conversation);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConversationEntity>> getConversationDetail({
    required String conversationId,
  }) async {
    try {
      final conversation = await messageRemoteDataSource.getConversationDetail(
        conversationId: conversationId,
      );
      return Right(conversation);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteConversation({
    required String conversationId,
  }) async {
    try {
      await messageRemoteDataSource.deleteConversation(
        conversationId: conversationId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConversationEntity>> pinConversation({
    required String conversationId,
    required bool isPinned,
  }) async {
    try {
      final conversation = await messageRemoteDataSource.pinConversation(
        conversationId: conversationId,
        isPinned: isPinned,
      );
      return Right(conversation);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages({
    required String conversationId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final messages = await messageRemoteDataSource.getMessages(
        conversationId: conversationId,
        page: page,
        size: size,
      );
      return Right(messages);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final message = await messageRemoteDataSource.sendMessage(
        conversationId: conversationId,
        content: content,
        type: type,
        metadata: metadata,
      );
      return Right(message);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> recallMessage({
    required int messageId,
  }) async {
    try {
      await messageRemoteDataSource.recallMessage(
        messageId: messageId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markConversationAsRead({
    required String conversationId,
  }) async {
    try {
      await messageRemoteDataSource.markConversationAsRead(
        conversationId: conversationId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    int page = 1,
    int size = 20,
    String? type,
  }) async {
    try {
      final notifications = await notificationRemoteDataSource.getNotifications(
        page: page,
        size: size,
        type: type,
      );
      return Right(notifications);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markNotificationAsRead({
    required int notificationId,
  }) async {
    try {
      await notificationRemoteDataSource.markNotificationAsRead(
        notificationId: notificationId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAllNotificationsAsRead() async {
    try {
      await notificationRemoteDataSource.markAllNotificationsAsRead();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadCount() async {
    try {
      final conversations = await messageRemoteDataSource.getConversations(
        page: 1,
        size: 100, // 获取更多会话以计算准确未读数
      );
      final unreadCount = conversations.fold<int>(
        0,
        (sum, conv) => sum + conv.unreadCount,
      );
      return Right(unreadCount);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getNotificationUnreadCount() async {
    try {
      final stats = await notificationRemoteDataSource.getNotificationStats();
      final unreadCount = stats['total_unread'] as int? ?? 0;
      return Right(unreadCount);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
