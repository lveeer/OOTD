/// API端点定义
/// 基础路径: /api/v1
class ApiEndpoints {
  static const String basePath = '/api/v1';

  // 基础接口
  static String health = '$basePath/health';

  // 认证相关
  static String sendSmsCode = '$basePath/auth/sms/send';
  static String verifySmsCode = '$basePath/auth/sms/verify';
  static String register = '$basePath/auth/register';
  static String login = '$basePath/auth/login';
  static String loginWithPassword = '$basePath/auth/login-password';
  static String refreshToken = '$basePath/auth/refresh';
  static String logout = '$basePath/auth/logout';

  // 用户相关
  static String user(int id) => '$basePath/users/$id';
  static String updateUser(int id) => '$basePath/users/$id';
  static String uploadAvatar(int id) => '$basePath/users/$id/avatar';
  static String changePassword(int id) => '$basePath/users/$id/password';
  static String changePhone(int id) => '$basePath/users/$id/phone';
  static String recommendedUsers = '$basePath/users/recommended';
  static String followUser(int id) => '$basePath/users/$id/follow';
  static String unfollowUser(int id) => '$basePath/users/$id/follow';
  static String getFollowers(int id) => '$basePath/users/$id/followers';
  static String getFollowing(int id) => '$basePath/users/$id/following';
  static String getUserPosts(int id) => '$basePath/users/$id/posts';
  static String getUserLikes(int id) => '$basePath/users/$id/likes';
  static String getUserCollections(int id) => '$basePath/users/$id/collections';
  static String searchUsers = '$basePath/users/search';

  // 帖子相关
  static String posts = '$basePath/posts';
  static String post(int id) => '$basePath/posts/$id';
  static String updatePost(int id) => '$basePath/posts/$id';
  static String deletePost(int id) => '$basePath/posts/$id';
  static String likePost(int id) => '$basePath/posts/$id/like';
  static String unlikePost(int id) => '$basePath/posts/$id/like';
  static String collectPost(int id) => '$basePath/posts/$id/collect';
  static String uncollectPost(int id) => '$basePath/posts/$id/collect';
  static String sharePost(int id) => '$basePath/posts/$id/share';
  static String postComments(int id) => '$basePath/posts/$id/comments';
  static String addPostTag(int id) => '$basePath/posts/$id/tags';
  static String removePostTag(int id, int tagId) =>
      '$basePath/posts/$id/tags/$tagId';
  static String addPostTopics(int id) => '$basePath/posts/$id/topics';
  static String removePostTopic(int id, int topicId) =>
      '$basePath/posts/$id/topics/$topicId';
  static String searchPosts = '$basePath/posts/search';

  // 评论相关
  static String comment(int id) => '$basePath/comments/$id';
  static String likeComment(int id) => '$basePath/comments/$id/like';
  static String unlikeComment(int id) => '$basePath/comments/$id/like';

  // Feed相关
  static String feed = '$basePath/feed';
  static String recommendFeed = '$basePath/feed/recommend';
  static String trendingFeed = '$basePath/feed/trending';

  // 收藏相关
  static String collections = '$basePath/collections';

  // 商品相关
  static String parseProduct = '$basePath/products/parse';
  static String convertLink = '$basePath/products/convert-link';
  static String parseTaobaoPassword =
      '$basePath/products/parse-taobao-password';
  static String product(int id) => '$basePath/products/$id';
  static String searchProducts = '$basePath/products/search';
  static String hotProducts = '$basePath/products/hot';
  static String refreshProduct(int id) => '$basePath/products/$id/refresh';
  static String collectProduct(int id) => '$basePath/products/$id/collect';
  static String uncollectProduct(int id) => '$basePath/products/$id/collect';
  static String collectedProducts = '$basePath/products/collected';

  // 分类相关
  static String categories = '$basePath/categories';
  static String category(int id) => '$basePath/categories/$id';
  static String updateCategory(int id) => '$basePath/categories/$id';
  static String deleteCategory(int id) => '$basePath/categories/$id';
  static String categoryProducts(int id) => '$basePath/categories/$id/products';

  // 上传相关
  static String uploadImage = '$basePath/upload/image';
  static String uploadVideo = '$basePath/upload/video';
  static String uploadBatch = '$basePath/upload/batch';
  static String get batchUploadImages => uploadBatch;

  // 钱包相关
  static String wallet = '$basePath/wallet';
  static String commissions = '$basePath/wallet/commissions';
  static String withdraw = '$basePath/wallet/withdraw';
  static String withdrawals = '$basePath/wallet/withdrawals';

  // 草稿箱相关
  static String drafts = '$basePath/drafts';
  static String draft(int id) => '$basePath/drafts/$id';
  static String updateDraft(int id) => '$basePath/drafts/$id';
  static String deleteDraft(int id) => '$basePath/drafts/$id';
  static String publishDraft(int id) => '$basePath/drafts/$id/publish';
  static String deleteDraftEndpoint(int id) => '$basePath/drafts/$id';

  // 数据分析相关
  static String gmvTrend = '$basePath/analytics/gmv-trend';
  static String conversionFunnel = '$basePath/analytics/conversion-funnel';
  static String categoryDistribution =
      '$basePath/analytics/category-distribution';
  static String postStats = '$basePath/analytics/post-stats';
  static String userStats = '$basePath/analytics/user-stats';

  // 聊天相关
  static String conversations = '$basePath/conversations';
  static String conversation(String id) => '$basePath/conversations/$id';
  static String conversationMessages(String id) =>
      '$basePath/conversations/$id/messages';
  static String pinConversation(String id) => '$basePath/conversations/$id/pin';
  static String markConversationRead(String id) =>
      '$basePath/conversations/$id/read';
  static String message(int id) => '$basePath/messages/$id';

  // 通知相关
  static String notifications = '$basePath/notifications';
  static String markNotificationRead(int id) =>
      '$basePath/notifications/$id/read';
  static String markAllNotificationsRead = '$basePath/notifications/read-all';
  static String notificationStats = '$basePath/notifications/stats';

  // 搜索相关
  static String search = '$basePath/search';
  static String searchHistory = '$basePath/search/history';
  static String deleteSearchHistory(int id) => '$basePath/search/history/$id';
  static String hotKeywords = '$basePath/search/hot-keywords';

  // 话题相关
  static String topics = '$basePath/topics';
  static String hotTopics = '$basePath/topics/hot';
  static String topic(int id) => '$basePath/topics/$id';
  static String updateTopic(int id) => '$basePath/topics/$id';
  static String deleteTopic(int id) => '$basePath/topics/$id';
  static String followTopic(int id) => '$basePath/topics/$id/follow';
  static String unfollowTopic(int id) => '$basePath/topics/$id/follow';
  static String searchTopics = '$basePath/topics/search';
  static String topicBySlug(String slug) => '$basePath/topics/slug/$slug';
  static String topicPosts(int id) => '$basePath/topics/$id/posts';

  // 配置相关
  static String config = '$basePath/config';
  static String homeConfig = '$basePath/config/home';
  static String configList = '$basePath/config/list';
  static String deleteConfig(String key) => '$basePath/config/$key';

  // 举报相关
  static String reports = '$basePath/reports';
  static String reportStats = '$basePath/reports/stats';
  static String report(int id) => '$basePath/reports/$id';
  static String handleReport(int id) => '$basePath/reports/$id/handle';

  // 推送相关
  static String registerPushToken = '$basePath/push/register';
  static String unregisterPushToken = '$basePath/push/unregister';
  static String pushTokens = '$basePath/push/tokens';
  static String sendPushNotification = '$basePath/push/send';

  // 管理员相关
  static String banUser(int id) => '$basePath/admin/users/$id/ban';
  static String unbanUser(int id) => '$basePath/admin/users/$id/unban';

  // WebSocket
  static String webSocket = '$basePath/ws';
}
