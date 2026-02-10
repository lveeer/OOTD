// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GmvTrendPoint _$GmvTrendPointFromJson(Map<String, dynamic> json) =>
    GmvTrendPoint(
      date: json['date'] as String,
      gmv: (json['gmv'] as num).toDouble(),
      orders: (json['orders'] as num).toInt(),
    );

Map<String, dynamic> _$GmvTrendPointToJson(GmvTrendPoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'gmv': instance.gmv,
      'orders': instance.orders,
    };

GmvTrendResponse _$GmvTrendResponseFromJson(Map<String, dynamic> json) =>
    GmvTrendResponse(
      period: json['period'] as String,
      total_gmv: (json['total_gmv'] as num).toDouble(),
      trend: (json['trend'] as List<dynamic>)
          .map((e) => GmvTrendPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GmvTrendResponseToJson(GmvTrendResponse instance) =>
    <String, dynamic>{
      'period': instance.period,
      'total_gmv': instance.total_gmv,
      'trend': instance.trend,
    };

ConversionFunnelResponse _$ConversionFunnelResponseFromJson(
        Map<String, dynamic> json) =>
    ConversionFunnelResponse(
      exposure: (json['exposure'] as num).toInt(),
      click: (json['click'] as num).toInt(),
      add_cart: (json['add_cart'] as num).toInt(),
      order: (json['order'] as num).toInt(),
      rates: ConversionRates.fromJson(json['rates'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConversionFunnelResponseToJson(
        ConversionFunnelResponse instance) =>
    <String, dynamic>{
      'exposure': instance.exposure,
      'click': instance.click,
      'add_cart': instance.add_cart,
      'order': instance.order,
      'rates': instance.rates,
    };

ConversionRates _$ConversionRatesFromJson(Map<String, dynamic> json) =>
    ConversionRates(
      click_rate: (json['click_rate'] as num).toDouble(),
      add_cart_rate: (json['add_cart_rate'] as num).toDouble(),
      order_rate: (json['order_rate'] as num).toDouble(),
    );

Map<String, dynamic> _$ConversionRatesToJson(ConversionRates instance) =>
    <String, dynamic>{
      'click_rate': instance.click_rate,
      'add_cart_rate': instance.add_cart_rate,
      'order_rate': instance.order_rate,
    };

CategoryDistributionData _$CategoryDistributionDataFromJson(
        Map<String, dynamic> json) =>
    CategoryDistributionData(
      category_id: json['category_id'] as String,
      category_name: json['category_name'] as String,
      count: (json['count'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
      gmv: (json['gmv'] as num).toDouble(),
    );

Map<String, dynamic> _$CategoryDistributionDataToJson(
        CategoryDistributionData instance) =>
    <String, dynamic>{
      'category_id': instance.category_id,
      'category_name': instance.category_name,
      'count': instance.count,
      'percentage': instance.percentage,
      'gmv': instance.gmv,
    };

CategoryDistributionResponse _$CategoryDistributionResponseFromJson(
        Map<String, dynamic> json) =>
    CategoryDistributionResponse(
      categories: (json['categories'] as List<dynamic>)
          .map((e) =>
              CategoryDistributionData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryDistributionResponseToJson(
        CategoryDistributionResponse instance) =>
    <String, dynamic>{
      'categories': instance.categories,
    };

PostDailyStats _$PostDailyStatsFromJson(Map<String, dynamic> json) =>
    PostDailyStats(
      date: json['date'] as String,
      posts: (json['posts'] as num).toInt(),
      views: (json['views'] as num).toInt(),
      likes: (json['likes'] as num).toInt(),
    );

Map<String, dynamic> _$PostDailyStatsToJson(PostDailyStats instance) =>
    <String, dynamic>{
      'date': instance.date,
      'posts': instance.posts,
      'views': instance.views,
      'likes': instance.likes,
    };

PostStatsResponse _$PostStatsResponseFromJson(Map<String, dynamic> json) =>
    PostStatsResponse(
      period: json['period'] as String,
      total_posts: (json['total_posts'] as num).toInt(),
      total_views: (json['total_views'] as num).toInt(),
      total_likes: (json['total_likes'] as num).toInt(),
      total_comments: (json['total_comments'] as num).toInt(),
      total_shares: (json['total_shares'] as num).toInt(),
      avg_views: (json['avg_views'] as num).toDouble(),
      avg_likes: (json['avg_likes'] as num).toDouble(),
      daily_stats: (json['daily_stats'] as List<dynamic>)
          .map((e) => PostDailyStats.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PostStatsResponseToJson(PostStatsResponse instance) =>
    <String, dynamic>{
      'period': instance.period,
      'total_posts': instance.total_posts,
      'total_views': instance.total_views,
      'total_likes': instance.total_likes,
      'total_comments': instance.total_comments,
      'total_shares': instance.total_shares,
      'avg_views': instance.avg_views,
      'avg_likes': instance.avg_likes,
      'daily_stats': instance.daily_stats,
    };

UserStatsResponse _$UserStatsResponseFromJson(Map<String, dynamic> json) =>
    UserStatsResponse(
      user_id: json['user_id'] as String,
      total_posts: (json['total_posts'] as num).toInt(),
      total_views: (json['total_views'] as num).toInt(),
      total_likes: (json['total_likes'] as num).toInt(),
      total_followers: (json['total_followers'] as num).toInt(),
      total_commission: (json['total_commission'] as num).toDouble(),
      created_at: json['created_at'] as String,
    );

Map<String, dynamic> _$UserStatsResponseToJson(UserStatsResponse instance) =>
    <String, dynamic>{
      'user_id': instance.user_id,
      'total_posts': instance.total_posts,
      'total_views': instance.total_views,
      'total_likes': instance.total_likes,
      'total_followers': instance.total_followers,
      'total_commission': instance.total_commission,
      'created_at': instance.created_at,
    };
