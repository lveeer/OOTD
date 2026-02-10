// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePostRequest _$CreatePostRequestFromJson(Map<String, dynamic> json) =>
    CreatePostRequest(
      content: json['content'] as String,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>?)?.map((e) => e as String).toList(),
      location: json['location'] as String?,
    );

Map<String, dynamic> _$CreatePostRequestToJson(CreatePostRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
    };

UpdatePostRequest _$UpdatePostRequestFromJson(Map<String, dynamic> json) =>
    UpdatePostRequest(
      content: json['content'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>?)?.map((e) => e as String).toList(),
      location: json['location'] as String?,
    );

Map<String, dynamic> _$UpdatePostRequestToJson(UpdatePostRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
    };

SharePostRequest _$SharePostRequestFromJson(Map<String, dynamic> json) =>
    SharePostRequest(
      platform: json['platform'] as String,
    );

Map<String, dynamic> _$SharePostRequestToJson(SharePostRequest instance) =>
    <String, dynamic>{
      'platform': instance.platform,
    };

SharePostResponse _$SharePostResponseFromJson(Map<String, dynamic> json) =>
    SharePostResponse(
      share_count: (json['share_count'] as num).toInt(),
      share_url: json['share_url'] as String,
    );

Map<String, dynamic> _$SharePostResponseToJson(SharePostResponse instance) =>
    <String, dynamic>{
      'share_count': instance.share_count,
      'share_url': instance.share_url,
    };

AddPostTagRequest _$AddPostTagRequestFromJson(Map<String, dynamic> json) =>
    AddPostTagRequest(
      product_id: (json['product_id'] as num).toInt(),
      image_index: (json['image_index'] as num).toInt(),
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );

Map<String, dynamic> _$AddPostTagRequestToJson(AddPostTagRequest instance) =>
    <String, dynamic>{
      'product_id': instance.product_id,
      'image_index': instance.image_index,
      'x': instance.x,
      'y': instance.y,
    };

Post _$PostFromJson(Map<String, dynamic> json) => Post(
      id: json['id'] as String,
      author_id: json['author_id'] as String,
      author: json['author'] == null
          ? null
          : PostAuthor.fromJson(json['author'] as Map<String, dynamic>),
      content: json['content'] as String,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      topics:
          (json['topics'] as List<dynamic>).map((e) => e as String).toList(),
      location: json['location'] as String?,
      status: json['status'] as String,
      view_count: (json['view_count'] as num).toInt(),
      like_count: (json['like_count'] as num).toInt(),
      comment_count: (json['comment_count'] as num).toInt(),
      share_count: (json['share_count'] as num).toInt(),
      is_liked: json['is_liked'] as bool,
      is_collected: json['is_collected'] as bool,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$PostToJson(Post instance) => <String, dynamic>{
      'id': instance.id,
      'author_id': instance.author_id,
      'author': instance.author,
      'content': instance.content,
      'images': instance.images,
      'topics': instance.topics,
      'location': instance.location,
      'status': instance.status,
      'view_count': instance.view_count,
      'like_count': instance.like_count,
      'comment_count': instance.comment_count,
      'share_count': instance.share_count,
      'is_liked': instance.is_liked,
      'is_collected': instance.is_collected,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
