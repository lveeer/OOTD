import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

/// 统一 API 响应模型
@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final int code;
  final String message;
  final T? data;

  ApiResponse({
    required this.code,
    required this.message,
    this.data,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);

  bool get isSuccess => code == 0;
  bool get isError => code != 0;
}

/// 分页响应包装（用于 items 字段名的情况）
@JsonSerializable(genericArgumentFactories: true)
class PaginatedData<T> {
  final List<T> items;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  PaginatedData({
    required this.items,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory PaginatedData.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PaginatedDataFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PaginatedDataToJson(this, toJsonT);
}

/// 帖子分页响应（使用 posts 字段）
@JsonSerializable(genericArgumentFactories: true)
class PostPaginatedResponse<T> {
  final List<T> posts;
  final int total;
  final int page;
  final int page_size;
  final int? total_pages;
  final bool has_more;

  PostPaginatedResponse({
    required this.posts,
    required this.total,
    required this.page,
    required this.page_size,
    this.total_pages,
    required this.has_more,
  });

  factory PostPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PostPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PostPaginatedResponseToJson(this, toJsonT);
}

/// 评论分页响应（使用 comments 字段）
@JsonSerializable(genericArgumentFactories: true)
class CommentPaginatedResponse<T> {
  final List<T> comments;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  CommentPaginatedResponse({
    required this.comments,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory CommentPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$CommentPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$CommentPaginatedResponseToJson(this, toJsonT);
}

/// 商品分页响应（使用 products 字段）
@JsonSerializable(genericArgumentFactories: true)
class ProductPaginatedResponse<T> {
  final List<T> products;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  ProductPaginatedResponse({
    required this.products,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory ProductPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ProductPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ProductPaginatedResponseToJson(this, toJsonT);
}

/// 佣金记录分页响应（使用 records 字段）
@JsonSerializable(genericArgumentFactories: true)
class CommissionPaginatedResponse<T> {
  final List<T> records;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  CommissionPaginatedResponse({
    required this.records,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory CommissionPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$CommissionPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$CommissionPaginatedResponseToJson(this, toJsonT);
}

/// 提现记录分页响应（使用 withdrawals 字段）
@JsonSerializable(genericArgumentFactories: true)
class WithdrawalPaginatedResponse<T> {
  final List<T> withdrawals;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  WithdrawalPaginatedResponse({
    required this.withdrawals,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory WithdrawalPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$WithdrawalPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$WithdrawalPaginatedResponseToJson(this, toJsonT);
}

/// 草稿分页响应（使用 drafts 字段）
@JsonSerializable(genericArgumentFactories: true)
class DraftPaginatedResponse<T> {
  final List<T> drafts;
  final int total;
  final int page;
  final int page_size;
  final int total_pages;
  final bool has_more;

  DraftPaginatedResponse({
    required this.drafts,
    required this.total,
    required this.page,
    required this.page_size,
    required this.total_pages,
    required this.has_more,
  });

  factory DraftPaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$DraftPaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$DraftPaginatedResponseToJson(this, toJsonT);
}

/// 分类列表响应
@JsonSerializable(genericArgumentFactories: true)
class CategoriesResponse<T> {
  final List<T> categories;

  CategoriesResponse({required this.categories});

  factory CategoriesResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$CategoriesResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$CategoriesResponseToJson(this, toJsonT);
}
