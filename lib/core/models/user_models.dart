import 'package:json_annotation/json_annotation.dart';

part 'user_models.g.dart';

/// 完整用户信息
@JsonSerializable()
class User {
  final int id;
  final String phone;
  final String? email;
  final String? nickname;
  final String? avatar;
  final String? background;
  final String? bio;
  final String status;
  final bool is_verified;
  final String? taobao_pid;
  final String? jd_pid;
  final int followers_count;
  final int following_count;
  final int posts_count;
  final double? balance;
  final double? total_commission;
  final String? last_login_at;
  final String created_at;
  final String updated_at;
  final bool is_followed;

  User({
    required this.id,
    required this.phone,
    this.email,
    this.nickname,
    this.avatar,
    this.background,
    this.bio,
    required this.status,
    required this.is_verified,
    this.taobao_pid,
    this.jd_pid,
    required this.followers_count,
    required this.following_count,
    required this.posts_count,
    this.balance,
    this.total_commission,
    this.last_login_at,
    required this.created_at,
    required this.updated_at,
    this.is_followed = false,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

/// 更新用户资料请求
@JsonSerializable()
class UpdateProfileRequest {
  final String? nickname;
  final String? avatar;
  final String? background;
  final String? bio;

  UpdateProfileRequest({
    this.nickname,
    this.avatar,
    this.background,
    this.bio,
  });

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}

/// 粉丝/关注用户信息
@JsonSerializable()
class FollowerUser {
  final int id;
  final String? nickname;
  final String? avatar;
  final bool is_verified;
  final bool is_followed;
  final String? followed_at;

  FollowerUser({
    required this.id,
    this.nickname,
    this.avatar,
    required this.is_verified,
    required this.is_followed,
    this.followed_at,
  });

  factory FollowerUser.fromJson(Map<String, dynamic> json) =>
      _$FollowerUserFromJson(json);

  Map<String, dynamic> toJson() => _$FollowerUserToJson(this);
}

/// 帖子作者信息（简化版）
@JsonSerializable()
class PostAuthor {
  final int id;
  final String? nickname;
  final String? avatar;
  final bool is_verified;
  final bool is_followed;

  PostAuthor({
    required this.id,
    this.nickname,
    this.avatar,
    required this.is_verified,
    this.is_followed = false,
  });

  factory PostAuthor.fromJson(Map<String, dynamic> json) =>
      _$PostAuthorFromJson(json);

  Map<String, dynamic> toJson() => _$PostAuthorToJson(this);
}

/// 评论用户信息
@JsonSerializable()
class CommentUser {
  final int id;
  final String? nickname;
  final String? avatar;

  CommentUser({
    required this.id,
    this.nickname,
    this.avatar,
  });

  factory CommentUser.fromJson(Map<String, dynamic> json) =>
      _$CommentUserFromJson(json);

  Map<String, dynamic> toJson() => _$CommentUserToJson(this);
}
