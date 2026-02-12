// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    ApiResponse<T>(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      data: _$nullableGenericFromJson(json['data'], fromJsonT),
    );

Map<String, dynamic> _$ApiResponseToJson<T>(
  ApiResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': _$nullableGenericToJson(instance.data, toJsonT),
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);

PaginatedData<T> _$PaginatedDataFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    PaginatedData<T>(
      items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num).toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$PaginatedDataToJson<T>(
  PaginatedData<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'items': instance.items.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

PostPaginatedResponse<T> _$PostPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    PostPaginatedResponse<T>(
      posts: (json['posts'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num?)?.toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$PostPaginatedResponseToJson<T>(
  PostPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'posts': instance.posts.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

CommentPaginatedResponse<T> _$CommentPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    CommentPaginatedResponse<T>(
      comments: (json['comments'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num?)?.toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$CommentPaginatedResponseToJson<T>(
  CommentPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'comments': instance.comments.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

ProductPaginatedResponse<T> _$ProductPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    ProductPaginatedResponse<T>(
      products: (json['products'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num).toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$ProductPaginatedResponseToJson<T>(
  ProductPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'products': instance.products.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

CommissionPaginatedResponse<T> _$CommissionPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    CommissionPaginatedResponse<T>(
      records: (json['records'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num).toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$CommissionPaginatedResponseToJson<T>(
  CommissionPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'records': instance.records.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

WithdrawalPaginatedResponse<T> _$WithdrawalPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    WithdrawalPaginatedResponse<T>(
      withdrawals:
          (json['withdrawals'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num).toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$WithdrawalPaginatedResponseToJson<T>(
  WithdrawalPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'withdrawals': instance.withdrawals.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

DraftPaginatedResponse<T> _$DraftPaginatedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    DraftPaginatedResponse<T>(
      drafts: (json['drafts'] as List<dynamic>).map(fromJsonT).toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
      total_pages: (json['total_pages'] as num).toInt(),
      has_more: json['has_more'] as bool,
    );

Map<String, dynamic> _$DraftPaginatedResponseToJson<T>(
  DraftPaginatedResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'drafts': instance.drafts.map(toJsonT).toList(),
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.page_size,
      'total_pages': instance.total_pages,
      'has_more': instance.has_more,
    };

CategoriesResponse<T> _$CategoriesResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    CategoriesResponse<T>(
      categories: (json['categories'] as List<dynamic>).map(fromJsonT).toList(),
    );

Map<String, dynamic> _$CategoriesResponseToJson<T>(
  CategoriesResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'categories': instance.categories.map(toJsonT).toList(),
    };
