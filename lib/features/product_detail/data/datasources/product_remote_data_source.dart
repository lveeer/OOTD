import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/product_models.dart';
import '../../../../core/network/api_service.dart';

/// 商品远程数据源
@injectable
class ProductRemoteDataSource {
  final ApiService _apiService;

  ProductRemoteDataSource(this._apiService);

  /// 解析商品链接
  Future<Product> parseProduct(String url) async {
    return await _apiService.post(
      ApiEndpoints.parseProduct,
      data: ParseProductRequest(url: url).toJson(),
      parser: (data) {
        return Product.fromJson(data);
      },
    );
  }

  /// 商品转链
  Future<ConvertLinkResponse> convertLink({
    required String productUrl,
    required String platform,
  }) async {
    return await _apiService.post(
      ApiEndpoints.convertLink,
      data: ConvertLinkRequest(
        product_url: productUrl,
        platform: platform,
      ).toJson(),
      parser: (data) {
        return ConvertLinkResponse.fromJson(data);
      },
    );
  }

  /// 解析淘口令
  Future<ParseTaobaoPasswordResponse> parseTaobaoPassword(
    String password,
  ) async {
    return await _apiService.post(
      ApiEndpoints.parseTaobaoPassword,
      data: ParseTaobaoPasswordRequest(password: password).toJson(),
      parser: (data) {
        return ParseTaobaoPasswordResponse.fromJson(data);
      },
    );
  }

  /// 获取商品详情
  Future<Product> getProduct(int productId) async {
    return await _apiService.get(
      ApiEndpoints.product(productId),
      parser: (data) {
        return Product.fromJson(data);
      },
    );
  }

  /// 搜索商品
  Future<ProductPaginatedResponse> searchProducts({
    required String keyword,
    int page = 1,
    int size = 20,
    String? categoryId,
    String? platform,
  }) async {
    final queryParameters = <String, dynamic>{
      'keyword': keyword,
      'page': page,
      'size': size,
    };
    if (categoryId != null) {
      queryParameters['category_id'] = categoryId;
    }
    if (platform != null) {
      queryParameters['platform'] = platform;
    }

    return await _apiService.get(
      ApiEndpoints.searchProducts,
      queryParameters: queryParameters,
      parser: (data) {
        return ProductPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 获取热门商品
  Future<ProductPaginatedResponse> getHotProducts({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.hotProducts,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return ProductPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 刷新商品信息
  Future<Product> refreshProduct(int productId) async {
    return await _apiService.post(
      ApiEndpoints.refreshProduct(productId),
      parser: (data) {
        return Product.fromJson(data);
      },
    );
  }

  /// 收藏商品
  Future<void> collectProduct(int productId) async {
    await _apiService.post(
      ApiEndpoints.collectProduct(productId),
      parser: (data) => null,
    );
  }

  /// 取消收藏商品
  Future<void> uncollectProduct(int productId) async {
    await _apiService.delete(
      ApiEndpoints.uncollectProduct(productId),
      parser: (data) => null,
    );
  }

  /// 获取收藏的商品列表
  Future<ProductPaginatedResponse> getCollectedProducts({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.collectedProducts,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return ProductPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }
}