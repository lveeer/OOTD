import 'package:json_annotation/json_annotation.dart';

part 'product_models.g.dart';

/// 解析商品链接请求
@JsonSerializable()
class ParseProductRequest {
  final String url;

  ParseProductRequest({required this.url});

  factory ParseProductRequest.fromJson(Map<String, dynamic> json) =>
      _$ParseProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ParseProductRequestToJson(this);
}

/// 商品转链请求
@JsonSerializable()
class ConvertLinkRequest {
  final String product_url;
  final String platform;

  ConvertLinkRequest({
    required this.product_url,
    required this.platform,
  });

  factory ConvertLinkRequest.fromJson(Map<String, dynamic> json) =>
      _$ConvertLinkRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ConvertLinkRequestToJson(this);
}

/// 商品转链响应
@JsonSerializable()
class ConvertLinkResponse {
  final String converted_url;
  final String taobao_password;
  final Product product;

  ConvertLinkResponse({
    required this.converted_url,
    required this.taobao_password,
    required this.product,
  });

  factory ConvertLinkResponse.fromJson(Map<String, dynamic> json) =>
      _$ConvertLinkResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConvertLinkResponseToJson(this);
}

/// 解析淘口令请求
@JsonSerializable()
class ParseTaobaoPasswordRequest {
  final String password;

  ParseTaobaoPasswordRequest({required this.password});

  factory ParseTaobaoPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ParseTaobaoPasswordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ParseTaobaoPasswordRequestToJson(this);
}

/// 解析淘口令响应
@JsonSerializable()
class ParseTaobaoPasswordResponse {
  final String product_url;
  final Product product;

  ParseTaobaoPasswordResponse({
    required this.product_url,
    required this.product,
  });

  factory ParseTaobaoPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ParseTaobaoPasswordResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ParseTaobaoPasswordResponseToJson(this);
}

/// 商品模型
@JsonSerializable()
class Product {
  final String id;
  final String platform;
  final String platform_product_id;
  final String title;
  final String image_url;
  final double price;
  final double? original_price;
  final double? final_price;
  final double commission;
  final double commission_rate;
  final double? coupon_amount;
  final String? coupon_url;
  final String? click_url;
  final String original_url;
  final int sales_count;
  final double rating;
  final String? shop_name;
  final String? category_id;
  final bool is_collected;
  final String created_at;

  Product({
    required this.id,
    required this.platform,
    required this.platform_product_id,
    required this.title,
    required this.image_url,
    required this.price,
    this.original_price,
    this.final_price,
    required this.commission,
    required this.commission_rate,
    this.coupon_amount,
    this.coupon_url,
    this.click_url,
    required this.original_url,
    required this.sales_count,
    required this.rating,
    this.shop_name,
    this.category_id,
    required this.is_collected,
    required this.created_at,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

/// 商品平台
enum ProductPlatform {
  taobao('taobao'),
  jd('jd');

  final String value;
  const ProductPlatform(this.value);

  static ProductPlatform fromValue(String value) {
    return ProductPlatform.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ProductPlatform.taobao,
    );
  }
}

/// 分类模型
@JsonSerializable()
class Category {
  final int id;
  final String name;
  final int? parent_id;
  final int level;
  final int sort_order;
  final String? icon;
  final List<Category> children;

  Category({
    required this.id,
    required this.name,
    this.parent_id,
    required this.level,
    required this.sort_order,
    this.icon,
    required this.children,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

/// 创建分类请求
@JsonSerializable()
class CreateCategoryRequest {
  final String name;
  final int? parent_id;
  final int? sort_order;
  final String? icon;

  CreateCategoryRequest({
    required this.name,
    this.parent_id,
    this.sort_order,
    this.icon,
  });

  factory CreateCategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCategoryRequestToJson(this);
}

/// 更新分类请求
@JsonSerializable()
class UpdateCategoryRequest {
  final String? name;
  final int? sort_order;
  final String? icon;

  UpdateCategoryRequest({
    this.name,
    this.sort_order,
    this.icon,
  });

  factory UpdateCategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateCategoryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateCategoryRequestToJson(this);
}
