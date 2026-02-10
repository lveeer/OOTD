import 'package:equatable/equatable.dart';

/// 用户实体
class UserEntity extends Equatable {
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
        followersCount,
        followingCount,
        postsCount,
        isVerified,
        createdAt,
        updatedAt,
      ];
}
