import 'package:json_annotation/json_annotation.dart';
import 'user_models.dart';

part 'comment_models.g.dart';

/// 创建评论请求
@JsonSerializable()
class CreateCommentRequest {
  final String content;
  final int? parent_id;

  CreateCommentRequest({
    required this.content,
    this.parent_id,
  });

  factory CreateCommentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCommentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCommentRequestToJson(this);
}

/// 收藏帖子请求
@JsonSerializable()
class CollectPostRequest {
  final String? note;

  CollectPostRequest({this.note});

  factory CollectPostRequest.fromJson(Map<String, dynamic> json) =>
      _$CollectPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CollectPostRequestToJson(this);
}

/// 评论模型
@JsonSerializable()
class Comment {
  final String id;
  final String post_id;
  final String user_id;
  final CommentUser? user;
  final String? parent_id;
  final String content;
  final int like_count;
  final bool is_liked;
  final String created_at;
  final String updated_at;
  final List<Comment>? replies;

  Comment({
    required this.id,
    required this.post_id,
    required this.user_id,
    this.user,
    this.parent_id,
    required this.content,
    required this.like_count,
    required this.is_liked,
    required this.created_at,
    required this.updated_at,
    this.replies,
  });

  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);

  Map<String, dynamic> toJson() => _$CommentToJson(this);
}
