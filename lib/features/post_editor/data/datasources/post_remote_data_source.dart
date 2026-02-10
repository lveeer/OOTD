import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/network/api_service.dart';

/// 帖子远程数据源（用于发布帖子）
@injectable
class PostEditorRemoteDataSource {
  final ApiService _apiService;

  PostEditorRemoteDataSource(this._apiService);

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

  /// 更新帖子
  Future<Post> updatePost({
    required int postId,
    String? content,
    List<String>? images,
    List<String>? topics,
    String? location,
  }) async {
    return await _apiService.put(
      ApiEndpoints.updatePost(postId),
      data: UpdatePostRequest(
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
}