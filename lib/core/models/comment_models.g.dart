// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCommentRequest _$CreateCommentRequestFromJson(
        Map<String, dynamic> json) =>
    CreateCommentRequest(
      content: json['content'] as String,
      parent_id: (json['parent_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CreateCommentRequestToJson(
        CreateCommentRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'parent_id': instance.parent_id,
    };

CollectPostRequest _$CollectPostRequestFromJson(Map<String, dynamic> json) =>
    CollectPostRequest(
      note: json['note'] as String?,
    );

Map<String, dynamic> _$CollectPostRequestToJson(CollectPostRequest instance) =>
    <String, dynamic>{
      'note': instance.note,
    };

Comment _$CommentFromJson(Map<String, dynamic> json) => Comment(
      id: (json['id'] as num).toInt(),
      post_id: (json['post_id'] as num).toInt(),
      user_id: (json['user_id'] as num).toInt(),
      user: json['user'] == null
          ? null
          : CommentUser.fromJson(json['user'] as Map<String, dynamic>),
      parent_id: (json['parent_id'] as num?)?.toInt(),
      content: json['content'] as String,
      like_count: (json['like_count'] as num).toInt(),
      is_liked: json['is_liked'] as bool,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
      replies: (json['replies'] as List<dynamic>?)
          ?.map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
      'id': instance.id,
      'post_id': instance.post_id,
      'user_id': instance.user_id,
      'user': instance.user,
      'parent_id': instance.parent_id,
      'content': instance.content,
      'like_count': instance.like_count,
      'is_liked': instance.is_liked,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'replies': instance.replies,
    };
