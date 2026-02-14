// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'draft_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveDraftRequest _$SaveDraftRequestFromJson(Map<String, dynamic> json) =>
    SaveDraftRequest(
      content: json['content'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>?)?.map((e) => e as String).toList(),
      location: json['location'] as String?,
    );

Map<String, dynamic> _$SaveDraftRequestToJson(SaveDraftRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
    };

Draft _$DraftFromJson(Map<String, dynamic> json) => Draft(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      content: json['content'] as String?,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>).map((e) => e as String).toList(),
      location: json['location'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$DraftToJson(Draft instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
