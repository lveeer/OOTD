import 'package:json_annotation/json_annotation.dart';

part 'analytics_models.g.dart';

/// GMV趋势数据点
@JsonSerializable()
class GmvTrendPoint {
  final String date;
  final double gmv;
  final int orders;

  GmvTrendPoint({
    required this.date,
    required this.gmv,
    required this.orders,
  });

  factory GmvTrendPoint.fromJson(Map<String, dynamic> json) =>
      _$GmvTrendPointFromJson(json);

  Map<String, dynamic> toJson() => _$GmvTrendPointToJson(this);
}

/// GMV趋势响应
@JsonSerializable()
class GmvTrendResponse {
  final String period;
  final double total_gmv;
  final List<GmvTrendPoint> trend;

  GmvTrendResponse({
    required this.period,
    required this.total_gmv,
    required this.trend,
  });

  factory GmvTrendResponse.fromJson(Map<String, dynamic> json) =>
      _$GmvTrendResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GmvTrendResponseToJson(this);
}

/// 转化漏斗响应
@JsonSerializable()
class ConversionFunnelResponse {
  final int exposure;
  final int click;
  final int add_cart;
  final int order;
  final ConversionRates rates;

  ConversionFunnelResponse({
    required this.exposure,
    required this.click,
    required this.add_cart,
    required this.order,
    required this.rates,
  });

  factory ConversionFunnelResponse.fromJson(Map<String, dynamic> json) =>
      _$ConversionFunnelResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConversionFunnelResponseToJson(this);
}

/// 转化率
@JsonSerializable()
class ConversionRates {
  final double click_rate;
  final double add_cart_rate;
  final double order_rate;

  ConversionRates({
    required this.click_rate,
    required this.add_cart_rate,
    required this.order_rate,
  });

  factory ConversionRates.fromJson(Map<String, dynamic> json) =>
      _$ConversionRatesFromJson(json);

  Map<String, dynamic> toJson() => _$ConversionRatesToJson(this);
}

/// 类目分布数据
@JsonSerializable()
class CategoryDistributionData {
  final String category_id;
  final String category_name;
  final int count;
  final double percentage;
  final double gmv;

  CategoryDistributionData({
    required this.category_id,
    required this.category_name,
    required this.count,
    required this.percentage,
    required this.gmv,
  });

  factory CategoryDistributionData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDistributionDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDistributionDataToJson(this);
}

/// 类目分布响应
@JsonSerializable()
class CategoryDistributionResponse {
  final List<CategoryDistributionData> categories;

  CategoryDistributionResponse({required this.categories});

  factory CategoryDistributionResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryDistributionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDistributionResponseToJson(this);
}

/// 帖子日统计数据
@JsonSerializable()
class PostDailyStats {
  final String date;
  final int posts;
  final int views;
  final int likes;

  PostDailyStats({
    required this.date,
    required this.posts,
    required this.views,
    required this.likes,
  });

  factory PostDailyStats.fromJson(Map<String, dynamic> json) =>
      _$PostDailyStatsFromJson(json);

  Map<String, dynamic> toJson() => _$PostDailyStatsToJson(this);
}

/// 帖子统计响应
@JsonSerializable()
class PostStatsResponse {
  final String period;
  final int total_posts;
  final int total_views;
  final int total_likes;
  final int total_comments;
  final int total_shares;
  final double avg_views;
  final double avg_likes;
  final List<PostDailyStats> daily_stats;

  PostStatsResponse({
    required this.period,
    required this.total_posts,
    required this.total_views,
    required this.total_likes,
    required this.total_comments,
    required this.total_shares,
    required this.avg_views,
    required this.avg_likes,
    required this.daily_stats,
  });

  factory PostStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$PostStatsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PostStatsResponseToJson(this);
}

/// 用户统计响应
@JsonSerializable()
class UserStatsResponse {
  final String user_id;
  final int total_posts;
  final int total_views;
  final int total_likes;
  final int total_followers;
  final double total_commission;
  final String created_at;

  UserStatsResponse({
    required this.user_id,
    required this.total_posts,
    required this.total_views,
    required this.total_likes,
    required this.total_followers,
    required this.total_commission,
    required this.created_at,
  });

  factory UserStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$UserStatsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatsResponseToJson(this);
}

/// 时间周期
enum AnalyticsPeriod {
  d7('7d'),
  d30('30d'),
  d90('90d');

  final String value;
  const AnalyticsPeriod(this.value);

  static AnalyticsPeriod fromValue(String value) {
    return AnalyticsPeriod.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AnalyticsPeriod.d7,
    );
  }
}
