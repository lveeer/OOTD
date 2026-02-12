import 'package:json_annotation/json_annotation.dart';
import 'user_models.dart';

part 'post_models.g.dart';

/// 创建帖子请求
@JsonSerializable()
class CreatePostRequest {
  final String content;
  final List<String> images;
  final List<String>? topics;
  final String? location;

  CreatePostRequest({
    required this.content,
    required this.images,
    this.topics,
    this.location,
  });

  factory CreatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$CreatePostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePostRequestToJson(this);
}

/// 更新帖子请求
@JsonSerializable()
class UpdatePostRequest {
  final String? content;
  final List<String>? images;
  final List<String>? topics;
  final String? location;

  UpdatePostRequest({
    this.content,
    this.images,
    this.topics,
    this.location,
  });

  factory UpdatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdatePostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdatePostRequestToJson(this);
}

/// 分享帖子请求
@JsonSerializable()
class SharePostRequest {
  final String platform;

  SharePostRequest({required this.platform});

  factory SharePostRequest.fromJson(Map<String, dynamic> json) =>
      _$SharePostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SharePostRequestToJson(this);
}

/// 分享帖子响应
@JsonSerializable()
class SharePostResponse {
  final int share_count;
  final String share_url;

  SharePostResponse({
    required this.share_count,
    required this.share_url,
  });

  factory SharePostResponse.fromJson(Map<String, dynamic> json) =>
      _$SharePostResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SharePostResponseToJson(this);
}

/// 添加商品标签请求
@JsonSerializable()
class AddPostTagRequest {
  final int product_id;
  final int image_index;
  final double x;
  final double y;

  AddPostTagRequest({
    required this.product_id,
    required this.image_index,
    required this.x,
    required this.y,
  });

  factory AddPostTagRequest.fromJson(Map<String, dynamic> json) =>
      _$AddPostTagRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddPostTagRequestToJson(this);
}

/// 帖子标签模型
@JsonSerializable()
class PostTag {
  final int id;
  final int post_id;
  final int product_id;
  final int image_index;
  final double x;
  final double y;
  final String created_at;
  final SimpleProduct? product;

  PostTag({
    required this.id,
    required this.post_id,
    required this.product_id,
    required this.image_index,
    required this.x,
    required this.y,
    required this.created_at,
    this.product,
  });

  factory PostTag.fromJson(Map<String, dynamic> json) =>
      _$PostTagFromJson(json);

  Map<String, dynamic> toJson() => _$PostTagToJson(this);
}

/// 简化商品模型（用于标签中的商品信息）
@JsonSerializable()
class SimpleProduct {
  final String id;
  final String title;
  final String image_url;
  final double price;
  final double commission;
  final String? click_url;

  SimpleProduct({
    required this.id,
    required this.title,
    required this.image_url,
    required this.price,
    required this.commission,
    this.click_url,
  });

  factory SimpleProduct.fromJson(Map<String, dynamic> json) =>
      _$SimpleProductFromJson(json);

  Map<String, dynamic> toJson() => _$SimpleProductToJson(this);
}

/// 帖子模型
@JsonSerializable()
class Post {
  final int id;
  final int author_id;
  final PostAuthor? author;
  final String content;
  final List<String> images;
  final List<String> topics;
  final List<PostTag>? tags;
  final String? location;
  final String status;
  final int view_count;
  final int like_count;
  final int comment_count;
  final int share_count;
  final bool is_liked;
  final bool is_collected;
  final String created_at;
  final String updated_at;

  Post({
    required this.id,
    required this.author_id,
    this.author,
    required this.content,
    required this.images,
    required this.topics,
    this.tags,
    this.location,
    required this.status,
    required this.view_count,
    required this.like_count,
    required this.comment_count,
    required this.share_count,
    required this.is_liked,
    required this.is_collected,
    required this.created_at,
    required this.updated_at,
  });

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);

  Map<String, dynamic> toJson() => _$PostToJson(this);
}

/// 帖子状态
enum PostStatus {
  draft('draft'),
  published('published'),
  deleted('deleted');

  final String value;
  const PostStatus(this.value);

  static PostStatus fromValue(String value) {
    return PostStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => PostStatus.published,
    );
  }
}

/// 分享平台
enum SharePlatform {
  wechat('wechat'),
  weibo('weibo'),
  qq('qq'),
  copy_link('copy_link');

  final String value;
  const SharePlatform(this.value);

  static SharePlatform fromValue(String value) {
    return SharePlatform.values.firstWhere(
      (e) => e.value == value,
      orElse: () => SharePlatform.copy_link,
    );
  }
}
