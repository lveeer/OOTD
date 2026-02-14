import 'package:equatable/equatable.dart';

class TopicEntity extends Equatable {
  final String id;
  final String name;
  final int postCount;
  final bool isHot;
  final String? coverImage;
  // 详情页扩展字段
  final String? slug;
  final String? description;
  final int followersCount;
  final bool isOfficial;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const TopicEntity({
    required this.id,
    required this.name,
    required this.postCount,
    required this.isHot,
    this.coverImage,
    this.slug,
    this.description,
    this.followersCount = 0,
    this.isOfficial = false,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        postCount,
        isHot,
        coverImage,
        slug,
        description,
        followersCount,
        isOfficial,
        status,
        createdAt,
        updatedAt,
      ];

  TopicEntity copyWith({
    String? id,
    String? name,
    int? postCount,
    bool? isHot,
    String? coverImage,
    String? slug,
    String? description,
    int? followersCount,
    bool? isOfficial,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TopicEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      postCount: postCount ?? this.postCount,
      isHot: isHot ?? this.isHot,
      coverImage: coverImage ?? this.coverImage,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      followersCount: followersCount ?? this.followersCount,
      isOfficial: isOfficial ?? this.isOfficial,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
