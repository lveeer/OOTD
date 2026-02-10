import 'package:json_annotation/json_annotation.dart';

part 'draft_models.g.dart';

/// 保存草稿请求
@JsonSerializable()
class SaveDraftRequest {
  final String? content;
  final List<String>? images;
  final List<String>? topics;
  final String? location;

  SaveDraftRequest({
    this.content,
    this.images,
    this.topics,
    this.location,
  });

  factory SaveDraftRequest.fromJson(Map<String, dynamic> json) =>
      _$SaveDraftRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SaveDraftRequestToJson(this);
}

/// 草稿模型
@JsonSerializable()
class Draft {
  final String id;
  final String user_id;
  final String? content;
  final List<String> images;
  final List<String> topics;
  final String? location;
  final String created_at;
  final String updated_at;

  Draft({
    required this.id,
    required this.user_id,
    this.content,
    required this.images,
    required this.topics,
    this.location,
    required this.created_at,
    required this.updated_at,
  });

  factory Draft.fromJson(Map<String, dynamic> json) => _$DraftFromJson(json);

  Map<String, dynamic> toJson() => _$DraftToJson(this);
}
