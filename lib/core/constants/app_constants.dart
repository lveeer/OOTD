/// 应用常量定义
class AppConstants {
  // 应用信息
  static const String appName = '今日穿搭';
  static const String appVersion = '1.0.0';

  // API端点
  static const String baseUrlLocal = 'http://172.16.0.81:8080';
  static const String baseUrlDev = 'https://dev-api.jinrichuanda.com';
  static const String baseUrlStaging = 'https://staging-api.jinrichuanda.com';
  static const String baseUrlProd = 'https://api.jinrichuanda.com';

  // WebSocket端点
  static const String wsUrlLocal = 'ws://172.16.0.81:8080';
  static const String wsUrlDev = 'wss://dev-api.jinrichuanda.com';
  static const String wsUrlStaging = 'wss://staging-api.jinrichuanda.com';
  static const String wsUrlProd = 'wss://api.jinrichuanda.com';

  // 当前使用的WebSocket URL（根据环境切换）
  static String get wsUrl => wsUrlLocal;

  // WebSocket API 路径 (根据 API 文档: /api/v1/ws)
  static const String wsPath = '/api/v1/ws';

  // WebSocket 心跳配置
  static const Duration wsHeartbeatInterval = Duration(seconds: 30);
  static const Duration wsReconnectInterval = Duration(seconds: 3);
  static const int wsMaxReconnectAttempts = 10;

  // 连接超时
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // 分页配置
  static const int defaultPageSize = 20;
  static const int feedPageSize = 20;

  // 图片配置
  static const int maxImageCount = 9;
  static const int imageMaxWidth = 1080;
  static const int imageMaxHeight = 1440;
  static const int imageCompressQuality = 85;

  // Hive存储Key
  static const String hiveBoxName = 'ootd_app';
  static const String hiveDraftsBoxName = 'post_drafts';
  static const String hiveUserBoxName = 'user_data';
  static const String hiveCacheBoxName = 'app_cache';

  // SecureStorage Key
  static const String secureTokenKey = 'auth_token';
  static const String secureRefreshTokenKey = 'refresh_token';
  static const String securePidKey = 'pid';
  static const String secureUserIdKey = 'user_id';

  // 主题色（极简白灰风格）
  static const int primaryColorValue = 0xFF000000; // 黑色作为主色
  static const int secondaryColorValue = 0xFF333333; // 深灰作为辅助色
  static const int backgroundColorValue = 0xFFFFFFFF; // 白色背景
  static const int surfaceColorValue = 0xFFF5F5F5; // 浅灰底色
  static const int errorColorValue = 0xFF333333; // 错误使用深灰
  static const int warningColorValue = 0xFF333333; // 警告使用深灰
  static const int successColorValue = 0xFF333333; // 成功使用深灰

  // 间距（极简风格，增加呼吸感）
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0; // 模块间距 20-30px
  static const double spacingXL = 32.0;

  // 圆角（极简风格，避免过大圆角）
  static const double radiusS = 4.0; // 小圆角
  static const double radiusM = 8.0; // 中圆角（卡片）
  static const double radiusL = 4.0; // 改为 4px，避免游戏感
  static const double radiusXL = 4.0; // 改为 4px，保持一致

  // 字体大小
  static const double fontSizeXS = 10.0;
  static const double fontSizeS = 12.0;
  static const double fontSizeM = 14.0;
  static const double fontSizeL = 16.0;
  static const double fontSizeXL = 18.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSizeXXXL = 32.0;

  // 布局
  static const double maxWidth = 600.0;
  static const double bottomSheetHeight = 400.0;
  static const double imageAspectRatio = 3.0 / 4.0;

  // 标签配置
  static const double tagMinDistance = 30.0; // 标签间最小距离(px)
  static const double tagLongPressDuration = 600; // 长按触发时长(ms)
  static const double tagScaleFactor = 1.2; // 拖拽时缩放倍数

  // 淘宝配置
  static const String taobaoScheme = 'taobao://';
  static const String jdScheme = 'openApp.jdMobile://';
  static const String tmallScheme = 'tmall://';
  static final RegExp taobaoPasswordRegex =
      RegExp(r'[￥$¢€£]([a-zA-Z0-9]{11})[￥$¢€£]');

  // 通知渠道
  static const String notificationChannelId = 'ootd_notifications';
  static const String notificationChannelName = '今日穿搭通知';
  static const String notificationChannelDescription = '佣金到账、审核结果等通知';

  // Token配置
  static const int accessTokenExpireSeconds = 7200; // 2小时
  static const int refreshTokenExpireDays = 30; // 30天

  // 限流配置
  static const int smsRateLimitPerMinute = 1; // 短信发送：1分钟1次
  static const int smsRateLimitPerHour = 5; // 短信发送：1小时5次
  static const int smsRateLimitPerDay = 10; // 短信发送：1天10次
  static const int apiRateLimitPerMinute = 100; // API请求：100请求/分钟
  static const int uploadRateLimitPerMinute = 10; // 文件上传：10次/分钟
  static const int productParseRateLimitPerMinute = 20; // 商品解析：20次/分钟

  // 文件上传限制
  static const int maxImageSizeMB = 10; // 图片最大10MB
  static const int maxVideoSizeMB = 100; // 视频最大100MB
  static const int maxVideoDurationSeconds = 300; // 视频最长5分钟
  static const int maxBatchUploadCount = 10; // 批量上传最多10个文件
  static const int maxFileSizeBytes = maxImageSizeMB * 1024 * 1024;
  static const int maxVideoSizeBytes = maxVideoSizeMB * 1024 * 1024;

  // 支持的图片格式
  static const List<String> supportedImageFormats = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
  ];

  // 支持的视频格式
  static const List<String> supportedVideoFormats = [
    'mp4',
    'mov',
    'avi',
  ];

  // 支持的商品平台
  static const List<String> supportedProductPlatforms = [
    'taobao',
    'jd',
  ];

  // 分页配置（根据API文档）
  static const int maxPageSize = 100; // 最大每页数量

  // 默认头像
  static const String defaultAvatarUrl =
      'https://www.gravatar.com/avatar/00000000000000000000000000000000?d=mp&f=y';
}
