import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/draft_models.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/network/api_service.dart';

/// 草稿箱远程数据源
@injectable
class DraftRemoteDataSource {
  final ApiService _apiService;

  DraftRemoteDataSource(this._apiService);

  /// 获取草稿列表
  Future<DraftPaginatedResponse> getDrafts({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.drafts,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return DraftPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 获取草稿详情
  Future<Draft> getDraft(int draftId) async {
    return await _apiService.get(
      ApiEndpoints.draft(draftId),
      parser: (data) {
        return Draft.fromJson(data);
      },
    );
  }

  /// 保存草稿
  Future<Draft> saveDraft({
    String? content,
    List<String>? images,
    List<String>? topics,
    String? location,
  }) async {
    return await _apiService.post(
      ApiEndpoints.drafts,
      data: SaveDraftRequest(
        content: content,
        images: images,
        topics: topics,
        location: location,
      ).toJson(),
      parser: (data) {
        return Draft.fromJson(data);
      },
    );
  }

  /// 更新草稿
  Future<Draft> updateDraft({
    required int draftId,
    String? content,
    List<String>? images,
    List<String>? topics,
    String? location,
  }) async {
    return await _apiService.put(
      ApiEndpoints.updateDraft(draftId),
      data: SaveDraftRequest(
        content: content,
        images: images,
        topics: topics,
        location: location,
      ).toJson(),
      parser: (data) {
        return Draft.fromJson(data);
      },
    );
  }

  /// 删除草稿
  Future<void> deleteDraft(int draftId) async {
    await _apiService.deleteNoData(
      ApiEndpoints.deleteDraft(draftId),
    );
  }

  /// 发布草稿
  Future<Post> publishDraft(int draftId) async {
    return await _apiService.post(
      ApiEndpoints.publishDraft(draftId),
      parser: (data) {
        return Post.fromJson(data);
      },
    );
  }
}