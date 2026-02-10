import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';

/// 消息远程数据源
/// 注意：消息功能需要通过 WebSocket 实现，本文件作为接口预留
@injectable
class MessageRemoteDataSource {
  /// 获取会话列表
  /// 注意：此功能需要通过 WebSocket 实现
  Future<dynamic> getConversations() async {
    throw NotImplementedException('消息会话列表需要通过 WebSocket 实现');
  }

  /// 获取系统通知列表
  /// 注意：此功能需要通过 WebSocket 实现
  Future<dynamic> getNotifications() async {
    throw NotImplementedException('消息通知需要通过 WebSocket 实现');
  }

  /// 获取会话消息列表
  /// 注意：此功能需要通过 WebSocket 实现
  Future<dynamic> getMessages({
    required String conversationId,
    int limit = 20,
  }) async {
    throw NotImplementedException('消息列表需要通过 WebSocket 实现');
  }

  /// 发送消息
  /// 注意：此功能需要通过 WebSocket 实现
  Future<dynamic> sendMessage({
    required String conversationId,
    required String content,
    String type = 'text',
    Map<String, dynamic>? metadata,
  }) async {
    throw NotImplementedException('发送消息需要通过 WebSocket 实现');
  }

  /// 标记消息为已读
  /// 注意：此功能需要通过 WebSocket 实现
  Future<void> markAsRead({
    required String conversationId,
  }) async {
    throw NotImplementedException('标记已读需要通过 WebSocket 实现');
  }

  /// 标记通知为已读
  /// 注意：此功能需要通过 WebSocket 实现
  Future<void> markNotificationAsRead({
    required String notificationId,
  }) async {
    throw NotImplementedException('标记通知已读需要通过 WebSocket 实现');
  }
}