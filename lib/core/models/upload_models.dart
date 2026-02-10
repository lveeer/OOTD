import 'package:json_annotation/json_annotation.dart';

part 'upload_models.g.dart';

/// 上传图片响应
@JsonSerializable()
class UploadImageResponse {
  final String url;

  UploadImageResponse({required this.url});

  factory UploadImageResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadImageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UploadImageResponseToJson(this);
}

/// 上传视频响应
@JsonSerializable()
class UploadVideoResponse {
  final String url;

  UploadVideoResponse({required this.url});

  factory UploadVideoResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadVideoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UploadVideoResponseToJson(this);
}

/// 批量上传响应
@JsonSerializable()
class BatchUploadResponse {
  final List<String> urls;

  BatchUploadResponse({required this.urls});

  factory BatchUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$BatchUploadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BatchUploadResponseToJson(this);
}
