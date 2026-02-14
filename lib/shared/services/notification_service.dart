import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/utils/logger.dart';

/// 本地通知服务
///
/// 用于在应用内显示本地通知，包括：
/// - 新消息提醒
/// - 系统通知提醒
@singleton
class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  /// 是否已初始化
  bool get isInitialized => _isInitialized;

  /// 初始化本地通知
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Android 13+ 需要请求通知权限
      if (Platform.isAndroid) {
        final status = await Permission.notification.request();
        AppLogger.info('Notification permission status: $status');
        if (status.isDenied) {
          AppLogger.warning('Notification permission denied');
        }
      }

      // Android 初始化设置
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

      // iOS 初始化设置
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      // 初始化设置
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
      );

      // 初始化
      await _notificationsPlugin.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationResponse,
      );

      _isInitialized = true;
      AppLogger.info('NotificationService initialized successfully');
    } catch (e) {
      AppLogger.error('Failed to initialize NotificationService', error: e);
    }
  }

  /// 创建 Android 通知渠道
  Future<void> createNotificationChannel() async {
    if (!_isInitialized) return;

    const androidChannel = AndroidNotificationChannel(
      'ootd_messages', // 渠道 ID
      '消息通知', // 渠道名称
      description: '私信和系统消息通知', // 渠道描述
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);
  }

  /// 显示消息通知
  Future<void> showMessageNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    if (!_isInitialized) {
      AppLogger.warning('NotificationService not initialized');
      return;
    }

    try {
      final androidDetails = AndroidNotificationDetails(
        'ootd_messages',
        '消息通知',
        channelDescription: '私信和系统消息通知',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
        enableVibration: true,
        playSound: true,
        styleInformation: body.length > 50
            ? BigTextStyleInformation(body)
            : null,
      );

      const darwinDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final details = NotificationDetails(
        android: androidDetails,
        iOS: darwinDetails,
      );

      await _notificationsPlugin.show(
        DateTime.now().millisecond, // 使用当前毫秒数作为通知 ID
        title,
        body,
        details,
        payload: payload,
      );

      AppLogger.debug('Message notification shown: $title - $body');
    } catch (e) {
      AppLogger.error('Failed to show message notification', error: e);
    }
  }

  /// 显示系统通知
  Future<void> showSystemNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    await showMessageNotification(
      title: title,
      body: body,
      payload: payload,
    );
  }

  /// 取消所有通知
  Future<void> cancelAllNotifications() async {
    if (!_isInitialized) return;
    await _notificationsPlugin.cancelAll();
  }

  /// 取消指定 ID 的通知
  Future<void> cancelNotification(int id) async {
    if (!_isInitialized) return;
    await _notificationsPlugin.cancel(id);
  }

  /// 处理通知点击
  void _onNotificationResponse(NotificationResponse response) {
    AppLogger.info('Notification clicked: ${response.payload}');
    // 可以在这里处理通知点击后的导航逻辑
  }

  /// 释放资源
  void dispose() {
    _isInitialized = false;
  }
}