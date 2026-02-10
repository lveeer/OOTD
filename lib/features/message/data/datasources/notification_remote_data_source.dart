import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_service.dart';
import '../../domain/entities/message_entity.dart';
import '../../../../shared/models/message.dart';

/// 通知远程数据源实现
/// 使用 REST API 接口实现通知功能
@injectable
class NotificationRemoteDataSource {
  final ApiService _apiService;

  NotificationRemoteDataSource(this._apiService);

  /// 获取通知列表
  Future<List<NotificationEntity>> getNotifications({
    int page = 1,
    int size = 20,
    String? type,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'size': size,
      };
      if (type != null) {
        queryParams['type'] = type;
      }

      final response = await _apiService.get(
        ApiEndpoints.notifications,
        queryParameters: queryParams,
        parser: (data) => data,
      );

      final notificationsData = response['notifications'] as List;
      return notificationsData.map((json) {
        return NotificationEntity(
          id: json['id'].toString(),
          type: _parseNotificationType(json['type']),
          title: json['title'] as String? ?? '',
          content: json['content'] as String? ?? '',
          actorId: json['actor_id']?.toString(),
          actorName: json['actor_name'] as String?,
          actorAvatar: json['actor_avatar'] as String?,
          postId: json['post_id']?.toString(),
          amount: json['amount'] as String?,
          createdAt: DateTime.parse(json['created_at']),
          isRead: json['is_read'] as bool? ?? false,
        );
      }).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 标记通知已读
  Future<void> markNotificationAsRead({
    required int notificationId,
  }) async {
    try {
      await _apiService.postNoData(
        ApiEndpoints.markNotificationRead(notificationId),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 标记所有通知已读
  Future<void> markAllNotificationsAsRead() async {
    try {
      await _apiService.postNoData(
        ApiEndpoints.markAllNotificationsRead,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 获取通知统计
  Future<Map<String, dynamic>> getNotificationStats() async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.notificationStats,
        parser: (data) => data,
      );

      return {
        'total_unread': response['total_unread'] as int? ?? 0,
        'by_type': response['by_type'] as Map<String, dynamic>? ?? {},
      };
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// 解析通知类型
  NotificationType _parseNotificationType(dynamic type) {
    if (type == null) return NotificationType.system;
    final typeStr = type.toString().toLowerCase();
    switch (typeStr) {
      case 'like':
        return NotificationType.like;
      case 'comment':
        return NotificationType.comment;
      case 'follow':
        return NotificationType.follow;
      case 'commission':
        return NotificationType.commission;
      default:
        return NotificationType.system;
    }
  }
}