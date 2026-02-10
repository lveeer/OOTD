// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadImageResponse _$UploadImageResponseFromJson(Map<String, dynamic> json) =>
    UploadImageResponse(
      url: json['url'] as String,
    );

Map<String, dynamic> _$UploadImageResponseToJson(
        UploadImageResponse instance) =>
    <String, dynamic>{
      'url': instance.url,
    };

UploadVideoResponse _$UploadVideoResponseFromJson(Map<String, dynamic> json) =>
    UploadVideoResponse(
      url: json['url'] as String,
    );

Map<String, dynamic> _$UploadVideoResponseToJson(
        UploadVideoResponse instance) =>
    <String, dynamic>{
      'url': instance.url,
    };

BatchUploadResponse _$BatchUploadResponseFromJson(Map<String, dynamic> json) =>
    BatchUploadResponse(
      urls: (json['urls'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$BatchUploadResponseToJson(
        BatchUploadResponse instance) =>
    <String, dynamic>{
      'urls': instance.urls,
    };
