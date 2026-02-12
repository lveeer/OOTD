import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String nickname;
  final String? avatar;
  final String? background;
  final String? bio;
  final String? phone;
  final String? email;
  final String? token;
  final String? refreshToken;
  final int followersCount;
  final int followingCount;
  final int postsCount;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.nickname,
    this.avatar,
    this.background,
    this.bio,
    this.phone,
    this.email,
    this.token,
    this.refreshToken,
    this.followersCount = 0,
    this.followingCount = 0,
    this.postsCount = 0,
    this.isVerified = false,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        nickname,
        avatar,
        background,
        bio,
        phone,
        email,
        token,
        refreshToken,
        followersCount,
        followingCount,
        postsCount,
        isVerified,
        createdAt,
        updatedAt,
      ];

  UserEntity copyWith({
    String? id,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
    String? phone,
    String? email,
    String? token,
    String? refreshToken,
    int? followersCount,
    int? followingCount,
    int? postsCount,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      avatar: avatar ?? this.avatar,
      background: background ?? this.background,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      postsCount: postsCount ?? this.postsCount,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// 转换为JSON（用于存储到Hive）
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nickname': nickname,
      'avatar': avatar,
      'background': background,
      'bio': bio,
      'phone': phone,
      'email': email,
      'followers_count': followersCount,
      'following_count': followingCount,
      'posts_count': postsCount,
      'is_verified': isVerified,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// 从JSON创建实例（用于从Hive读取）
  factory UserEntity.fromJson(Map<String, dynamic> json, {
    String? token,
    String? refreshToken,
  }) {
    return UserEntity(
      id: json['id']?.toString() ?? '',
      nickname: json['nickname'] ?? '',
      avatar: json['avatar'],
      background: json['background'],
      bio: json['bio'],
      phone: json['phone']?.toString(),
      email: json['email'],
      token: token,
      refreshToken: refreshToken,
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      followingCount: (json['following_count'] as num?)?.toInt() ?? 0,
      postsCount: (json['posts_count'] as num?)?.toInt() ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']),
    );
  }
}
