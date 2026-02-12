import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String nickname;
  final String? avatar;
  final String? background;
  final String? bio;
  final String? phone;
  final String? email;
  final int followersCount;
  final int followingCount;
  final int postsCount;
  final bool isVerified;
  final bool isFollowing;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.nickname,
    this.avatar,
    this.background,
    this.bio,
    this.phone,
    this.email,
    this.followersCount = 0,
    this.followingCount = 0,
    this.postsCount = 0,
    this.isVerified = false,
    this.isFollowing = false,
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
        followersCount,
        followingCount,
        postsCount,
        isVerified,
        isFollowing,
        createdAt,
        updatedAt,
      ];

  User copyWith({
    String? id,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
    String? phone,
    String? email,
    int? followersCount,
    int? followingCount,
    int? postsCount,
    bool? isVerified,
    bool? isFollowing,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      avatar: avatar ?? this.avatar,
      background: background ?? this.background,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      postsCount: postsCount ?? this.postsCount,
      isVerified: isVerified ?? this.isVerified,
      isFollowing: isFollowing ?? this.isFollowing,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nickname': nickname,
      'avatar': avatar,
      'background': background,
      'bio': bio,
      'phone': phone,
      'email': email,
      'followersCount': followersCount,
      'followingCount': followingCount,
      'postsCount': postsCount,
      'isVerified': isVerified,
      'isFollowing': isFollowing,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
