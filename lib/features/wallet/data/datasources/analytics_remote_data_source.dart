import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/analytics_models.dart';
import '../../../../core/network/api_service.dart';

/// 数据分析远程数据源
@injectable
class AnalyticsRemoteDataSource {
  final ApiService _apiService;

  AnalyticsRemoteDataSource(this._apiService);

  /// 获取GMV趋势
  Future<GmvTrendResponse> getGmvTrend({
    String period = '7d',
  }) async {
    return await _apiService.get(
      ApiEndpoints.gmvTrend,
      queryParameters: {
        'period': period,
      },
      parser: (data) {
        return GmvTrendResponse.fromJson(data);
      },
    );
  }

  /// 获取转化漏斗
  Future<ConversionFunnelResponse> getConversionFunnel({
    String? startDate,
    String? endDate,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (startDate != null) {
      queryParameters['start_date'] = startDate;
    }
    if (endDate != null) {
      queryParameters['end_date'] = endDate;
    }

    return await _apiService.get(
      ApiEndpoints.conversionFunnel,
      queryParameters: queryParameters,
      parser: (data) {
        return ConversionFunnelResponse.fromJson(data);
      },
    );
  }

  /// 获取类目分布
  Future<CategoryDistributionResponse> getCategoryDistribution({
    String? startDate,
    String? endDate,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (startDate != null) {
      queryParameters['start_date'] = startDate;
    }
    if (endDate != null) {
      queryParameters['end_date'] = endDate;
    }

    return await _apiService.get(
      ApiEndpoints.categoryDistribution,
      queryParameters: queryParameters,
      parser: (data) {
        return CategoryDistributionResponse.fromJson(data);
      },
    );
  }

  /// 获取帖子统计
  Future<PostStatsResponse> getPostStats({
    String period = '7d',
  }) async {
    return await _apiService.get(
      ApiEndpoints.postStats,
      queryParameters: {
        'period': period,
      },
      parser: (data) {
        return PostStatsResponse.fromJson(data);
      },
    );
  }

  /// 获取用户统计
  Future<UserStatsResponse> getUserStats() async {
    return await _apiService.get(
      ApiEndpoints.userStats,
      parser: (data) {
        return UserStatsResponse.fromJson(data);
      },
    );
  }
}