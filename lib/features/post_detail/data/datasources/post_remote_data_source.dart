import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/comment_models.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/network/api_service.dart';

/// 帖子远程数据源
@injectable
class PostRemoteDataSource {
  final ApiService _apiService;

  PostRemoteDataSource(this._apiService);

  /// 创建帖子
  Future<Post> createPost({
    required String content,
    required List<String> images,
    List<String>? topics,
    String? location,
  }) async {
    return await _apiService.post(
      ApiEndpoints.posts,
      data: CreatePostRequest(
        content: content,
        images: images,
        topics: topics,
        location: location,
      ).toJson(),
      parser: (data) {
        return Post.fromJson(data);
      },
    );
  }

  /// 获取帖子详情
  Future<Post> getPostDetail(int postId) async {
    return await _apiService.get(
      ApiEndpoints.post(postId),
      parser: (data) {
        return Post.fromJson(data);
      },
    );
  }

  /// 更新帖子
  Future<void> updatePost({
    required int postId,
    String? content,
    List<String>? images,
    List<String>? topics,
    String? location,
  }) async {
    await _apiService.put(
      ApiEndpoints.updatePost(postId),
      data: UpdatePostRequest(
        content: content,
        images: images,
        topics: topics,
        location: location,
      ).toJson(),
      parser: (data) => null,
    );
  }

  /// 删除帖子
  Future<void> deletePost(int postId) async {
    await _apiService.delete(
      ApiEndpoints.deletePost(postId),
      parser: (data) => null,
    );
  }

  /// 点赞帖子
  Future<void> likePost(int postId) async {
    await _apiService.post(
      ApiEndpoints.likePost(postId),
      parser: (data) => null,
    );
  }

  /// 取消点赞帖子
  Future<void> unlikePost(int postId) async {
    await _apiService.delete(
      ApiEndpoints.unlikePost(postId),
      parser: (data) => null,
    );
  }

  /// 收藏帖子
  Future<void> collectPost({
    required int postId,
    String? note,
  }) async {
    await _apiService.post(
      ApiEndpoints.collectPost(postId),
      data: CollectPostRequest(note: note).toJson(),
      parser: (data) => null,
    );
  }

  /// 取消收藏帖子
  Future<void> uncollectPost(int postId) async {
    await _apiService.delete(
      ApiEndpoints.uncollectPost(postId),
      parser: (data) => null,
    );
  }

  /// 分享帖子
  Future<SharePostResponse> sharePost({
    required int postId,
    required String platform,
  }) async {
    return await _apiService.post(
      ApiEndpoints.sharePost(postId),
      data: SharePostRequest(platform: platform).toJson(),
      parser: (data) {
        return SharePostResponse.fromJson(data);
      },
    );
  }

  /// 添加评论
  Future<Comment> addComment({
    required int postId,
    required String content,
    int? parentId,
  }) async {
    return await _apiService.post(
      ApiEndpoints.postComments(postId),
      data: CreateCommentRequest(
        content: content,
        parent_id: parentId,
      ).toJson(),
      parser: (data) {
        return Comment.fromJson(data);
      },
    );
  }

  /// 获取评论列表
  Future<CommentPaginatedResponse> getComments({
    required int postId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.postComments(postId),
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return CommentPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 删除评论
  Future<void> deleteComment(int commentId) async {
    await _apiService.delete(
      ApiEndpoints.comment(commentId),
      parser: (data) => null,
    );
  }

  /// 点赞评论
  Future<void> likeComment(int commentId) async {
    await _apiService.post(
      ApiEndpoints.likeComment(commentId),
      parser: (data) => null,
    );
  }

  /// 取消点赞评论
  Future<void> unlikeComment(int commentId) async {
    await _apiService.delete(
      ApiEndpoints.unlikeComment(commentId),
      parser: (data) => null,
    );
  }

  /// 添加商品标签
  Future<void> addPostTag({
    required int postId,
    required int productId,
    required int imageIndex,
    required double x,
    required double y,
  }) async {
    await _apiService.post(
      ApiEndpoints.addPostTag(postId),
      data: AddPostTagRequest(
        product_id: productId,
        image_index: imageIndex,
        x: x,
        y: y,
      ).toJson(),
      parser: (data) => null,
    );
  }

  /// 移除商品标签
  Future<void> removePostTag({
    required int postId,
    required int tagId,
  }) async {
    await _apiService.delete(
      ApiEndpoints.removePostTag(postId, tagId),
      parser: (data) => null,
    );
  }

  /// 关注用户
  Future<void> followUser(int userId) async {
    await _apiService.post(
      ApiEndpoints.followUser(userId),
      parser: (data) => null,
    );
  }

  /// 取消关注用户
  Future<void> unfollowUser(int userId) async {
    await _apiService.delete(
      ApiEndpoints.unfollowUser(userId),
      parser: (data) => null,
    );
  }
}
