import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/message.dart';

/// WebSocket 服务
class WebSocketService {
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  final StreamController<Message> _messageController =
      StreamController.broadcast();
  final StreamController<bool> _connectionController =
      StreamController.broadcast();
  bool _isConnected = false;
  String? _userId;
  String? _token;

  /// 消息流
  Stream<Message> get messageStream => _messageController.stream;

  /// 连接状态流
  Stream<bool> get connectionStream => _connectionController.stream;

  /// 是否已连接
  bool get isConnected => _isConnected;

  /// 连接 WebSocket
  Future<void> connect({
    required String userId,
    required String token,
  }) async {
    if (_isConnected) {
      AppLogger.warning('WebSocket already connected', tag: 'WebSocketService');
      return;
    }

    try {
      _userId = userId;
      _token = token;

      final uri =
          Uri.parse('${AppConstants.wsUrl}/ws?userId=$userId&token=$token');
      _channel = WebSocketChannel.connect(uri);

      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: _onError,
        onDone: _onDone,
        cancelOnError: false,
      );

      _isConnected = true;
      _connectionController.add(true);
      AppLogger.info('WebSocket connected', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to connect WebSocket',
          tag: 'WebSocketService', error: e);
      _isConnected = false;
      _connectionController.add(false);
      throw ConnectionException(message: 'WebSocket 连接失败');
    }
  }

  /// 断开连接
  Future<void> disconnect() async {
    if (!_isConnected) return;

    try {
      await _subscription?.cancel();
      await _channel?.sink.close();
      _channel = null;
      _isConnected = false;
      _connectionController.add(false);
      AppLogger.info('WebSocket disconnected', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to disconnect WebSocket',
          tag: 'WebSocketService', error: e);
    }
  }

  /// 发送消息
  Future<void> sendMessage(Message message) async {
    if (!_isConnected || _channel == null) {
      throw ConnectionException(message: 'WebSocket 未连接');
    }

    try {
      _channel!.sink.add(message.toJson());
      AppLogger.info('Message sent: ${message.id}', tag: 'WebSocketService');
    } catch (e) {
      AppLogger.error('Failed to send message',
          tag: 'WebSocketService', error: e);
      throw UnknownException(message: '发送消息失败');
    }
  }

  /// 发送心跳
  Future<void> sendHeartbeat() async {
    if (!_isConnected) return;

    try {
      _channel!.sink.add('ping');
    } catch (e) {
      AppLogger.error('Failed to send heartbeat',
          tag: 'WebSocketService', error: e);
    }
  }

  /// 处理接收到的消息
  void _onMessage(dynamic data) {
    try {
      if (data is String) {
        if (data == 'pong') {
          AppLogger.debug('Heartbeat received', tag: 'WebSocketService');
          return;
        }

        // 解析JSON字符串为Map
        final jsonData = jsonDecode(data) as Map<String, dynamic>;
        final message = Message.fromJson(jsonData);
        _messageController.add(message);
        AppLogger.debug('Message received: ${message.id}',
            tag: 'WebSocketService');
      }
    } catch (e) {
      AppLogger.error('Failed to parse message',
          tag: 'WebSocketService', error: e);
    }
  }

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

    // 自动重连
    if (_userId != null && _token != null) {
      _reconnect();
    }
  }

  /// 自动重连
  Future<void> _reconnect() async {
    AppLogger.info('Attempting to reconnect...', tag: 'WebSocketService');
    await Future.delayed(const Duration(seconds: 3));

    try {
      await connect(userId: _userId!, token: _token!);
    } catch (e) {
      AppLogger.error('Reconnect failed, will retry...',
          tag: 'WebSocketService', error: e);
      _reconnect();
    }
  }

  /// 释放资源
  void dispose() {
    disconnect();
    _messageController.close();
    _connectionController.close();
  }
}
