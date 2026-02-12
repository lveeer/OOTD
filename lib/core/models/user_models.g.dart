// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num).toInt(),
      phone: json['phone'] as String,
      email: json['email'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      background: json['background'] as String?,
      bio: json['bio'] as String?,
      status: json['status'] as String,
      is_verified: json['is_verified'] as bool,
      taobao_pid: json['taobao_pid'] as String?,
      jd_pid: json['jd_pid'] as String?,
      followers_count: (json['followers_count'] as num).toInt(),
      following_count: (json['following_count'] as num).toInt(),
      posts_count: (json['posts_count'] as num).toInt(),
      balance: (json['balance'] as num?)?.toDouble(),
      total_commission: (json['total_commission'] as num?)?.toDouble(),
      last_login_at: json['last_login_at'] as String?,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
      is_followed: json['is_followed'] as bool? ?? false,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'background': instance.background,
      'bio': instance.bio,
      'status': instance.status,
      'is_verified': instance.is_verified,
      'taobao_pid': instance.taobao_pid,
      'jd_pid': instance.jd_pid,
      'followers_count': instance.followers_count,
      'following_count': instance.following_count,
      'posts_count': instance.posts_count,
      'balance': instance.balance,
      'total_commission': instance.total_commission,
      'last_login_at': instance.last_login_at,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'is_followed': instance.is_followed,
    };

UpdateProfileRequest _$UpdateProfileRequestFromJson(
        Map<String, dynamic> json) =>
    UpdateProfileRequest(
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      background: json['background'] as String?,
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$UpdateProfileRequestToJson(
        UpdateProfileRequest instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'background': instance.background,
      'bio': instance.bio,
    };

FollowerUser _$FollowerUserFromJson(Map<String, dynamic> json) => FollowerUser(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      is_verified: json['is_verified'] as bool,
      is_followed: json['is_followed'] as bool,
      followed_at: json['followed_at'] as String?,
    );

Map<String, dynamic> _$FollowerUserToJson(FollowerUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'is_verified': instance.is_verified,
      'is_followed': instance.is_followed,
      'followed_at': instance.followed_at,
    };

PostAuthor _$PostAuthorFromJson(Map<String, dynamic> json) => PostAuthor(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      is_verified: json['is_verified'] as bool,
      is_followed: json['is_followed'] as bool? ?? false,
    );

Map<String, dynamic> _$PostAuthorToJson(PostAuthor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'is_verified': instance.is_verified,
      'is_followed': instance.is_followed,
    };

CommentUser _$CommentUserFromJson(Map<String, dynamic> json) => CommentUser(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$CommentUserToJson(CommentUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
    };
