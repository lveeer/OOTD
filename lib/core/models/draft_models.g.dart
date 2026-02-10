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
      user_id: json['user_id'] as String,
      content: json['content'] as String?,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>).map((e) => e as String).toList(),
      location: json['location'] as String?,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$DraftToJson(Draft instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
