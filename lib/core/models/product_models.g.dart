// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParseProductRequest _$ParseProductRequestFromJson(Map<String, dynamic> json) =>
    ParseProductRequest(
      url: json['url'] as String,
    );

Map<String, dynamic> _$ParseProductRequestToJson(
        ParseProductRequest instance) =>
    <String, dynamic>{
      'url': instance.url,
    };

ConvertLinkRequest _$ConvertLinkRequestFromJson(Map<String, dynamic> json) =>
    ConvertLinkRequest(
      product_url: json['product_url'] as String,
      platform: json['platform'] as String,
    );

Map<String, dynamic> _$ConvertLinkRequestToJson(ConvertLinkRequest instance) =>
    <String, dynamic>{
      'product_url': instance.product_url,
      'platform': instance.platform,
    };

ConvertLinkResponse _$ConvertLinkResponseFromJson(Map<String, dynamic> json) =>
    ConvertLinkResponse(
      converted_url: json['converted_url'] as String,
      taobao_password: json['taobao_password'] as String,
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConvertLinkResponseToJson(
        ConvertLinkResponse instance) =>
    <String, dynamic>{
      'converted_url': instance.converted_url,
      'taobao_password': instance.taobao_password,
      'product': instance.product,
    };

ParseTaobaoPasswordRequest _$ParseTaobaoPasswordRequestFromJson(
        Map<String, dynamic> json) =>
    ParseTaobaoPasswordRequest(
      password: json['password'] as String,
    );

Map<String, dynamic> _$ParseTaobaoPasswordRequestToJson(
        ParseTaobaoPasswordRequest instance) =>
    <String, dynamic>{
      'password': instance.password,
    };

ParseTaobaoPasswordResponse _$ParseTaobaoPasswordResponseFromJson(
        Map<String, dynamic> json) =>
    ParseTaobaoPasswordResponse(
      product_url: json['product_url'] as String,
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParseTaobaoPasswordResponseToJson(
        ParseTaobaoPasswordResponse instance) =>
    <String, dynamic>{
      'product_url': instance.product_url,
      'product': instance.product,
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: json['id'] as String,
      platform: json['platform'] as String,
      platform_product_id: json['platform_product_id'] as String,
      title: json['title'] as String,
      image_url: json['image_url'] as String,
      price: (json['price'] as num).toDouble(),
      original_price: (json['original_price'] as num?)?.toDouble(),
      final_price: (json['final_price'] as num?)?.toDouble(),
      commission: (json['commission'] as num).toDouble(),
      commission_rate: (json['commission_rate'] as num).toDouble(),
      coupon_amount: (json['coupon_amount'] as num?)?.toDouble(),
      coupon_url: json['coupon_url'] as String?,
      click_url: json['click_url'] as String?,
      original_url: json['original_url'] as String,
      sales_count: (json['sales_count'] as num).toInt(),
      rating: (json['rating'] as num).toDouble(),
      shop_name: json['shop_name'] as String?,
      category_id: json['category_id'] as String?,
      is_collected: json['is_collected'] as bool,
      created_at: json['created_at'] as String,
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'platform': instance.platform,
      'platform_product_id': instance.platform_product_id,
      'title': instance.title,
      'image_url': instance.image_url,
      'price': instance.price,
      'original_price': instance.original_price,
      'final_price': instance.final_price,
      'commission': instance.commission,
      'commission_rate': instance.commission_rate,
      'coupon_amount': instance.coupon_amount,
      'coupon_url': instance.coupon_url,
      'click_url': instance.click_url,
      'original_url': instance.original_url,
      'sales_count': instance.sales_count,
      'rating': instance.rating,
      'shop_name': instance.shop_name,
      'category_id': instance.category_id,
      'is_collected': instance.is_collected,
      'created_at': instance.created_at,
    };

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      parent_id: (json['parent_id'] as num?)?.toInt(),
      level: (json['level'] as num).toInt(),
      sort_order: (json['sort_order'] as num).toInt(),
      icon: json['icon'] as String?,
      children: (json['children'] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'parent_id': instance.parent_id,
      'level': instance.level,
      'sort_order': instance.sort_order,
      'icon': instance.icon,
      'children': instance.children,
    };

CreateCategoryRequest _$CreateCategoryRequestFromJson(
        Map<String, dynamic> json) =>
    CreateCategoryRequest(
      name: json['name'] as String,
      parent_id: (json['parent_id'] as num?)?.toInt(),
      sort_order: (json['sort_order'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$CreateCategoryRequestToJson(
        CreateCategoryRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'parent_id': instance.parent_id,
      'sort_order': instance.sort_order,
      'icon': instance.icon,
    };

UpdateCategoryRequest _$UpdateCategoryRequestFromJson(
        Map<String, dynamic> json) =>
    UpdateCategoryRequest(
      name: json['name'] as String?,
      sort_order: (json['sort_order'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$UpdateCategoryRequestToJson(
        UpdateCategoryRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'sort_order': instance.sort_order,
      'icon': instance.icon,
    };
