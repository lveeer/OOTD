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
  @JsonKey(name: 'user_id')
  final String userId;
  final String? content;
  final List<String> images;
  final List<String> topics;
  final String? location;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  Draft({
    required this.id,
    required this.userId,
    this.content,
    required this.images,
    required this.topics,
    this.location,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Draft.fromJson(Map<String, dynamic> json) => Draft(
        id: json['id'].toString(),
        userId: json['user_id'].toString(),
        content: json['content'] as String?,
        images: (json['images'] as List<dynamic>)
            .map((e) => e as String)
            .toList(),
        topics: (json['topics'] as List<dynamic>)
            .map((e) => e as String)
            .toList(),
        location: json['location'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'user_id': userId,
        'content': content,
        'images': images,
        'topics': topics,
        'location': location,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
