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
  static String refreshToken = '$basePath/auth/refresh';
  static String logout = '$basePath/auth/logout';

  // 用户相关
  static String user(int id) => '$basePath/users/$id';
  static String updateUser(int id) => '$basePath/users/$id';
  static String followUser(int id) => '$basePath/users/$id/follow';
  static String unfollowUser(int id) => '$basePath/users/$id/follow';
  static String getFollowers(int id) => '$basePath/users/$id/followers';
  static String getFollowing(int id) => '$basePath/users/$id/following';
  static String getUserPosts(int id) => '$basePath/users/$id/posts';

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
  static String searchPosts = '$basePath/posts/search';

  // 评论相关
  static String comment(int id) => '$basePath/comments/$id';
  static String likeComment(int id) => '$basePath/comments/$id/like';
  static String unlikeComment(int id) => '$basePath/comments/$id/like';

  // Feed相关
  static String feed = '$basePath/feed';
  static String recommendFeed = '$basePath/feed/recommend';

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

  // WebSocket
  static String webSocket = '$basePath/ws';
}
