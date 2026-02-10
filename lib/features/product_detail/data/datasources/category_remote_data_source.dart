import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/product_models.dart';
import '../../../../core/network/api_service.dart';

/// 分类远程数据源
@injectable
class CategoryRemoteDataSource {
  final ApiService _apiService;

  CategoryRemoteDataSource(this._apiService);

  /// 获取分类列表
  Future<List<Category>> getCategories() async {
    return await _apiService.get(
      ApiEndpoints.categories,
      parser: (data) {
        if (data is List) {
          return data
              .map((item) => Category.fromJson(item as Map<String, dynamic>))
              .toList();
        }
        return [];
      },
    );
  }

  /// 获取分类详情
  Future<Category> getCategory(int categoryId) async {
    return await _apiService.get(
      ApiEndpoints.category(categoryId),
      parser: (data) {
        return Category.fromJson(data);
      },
    );
  }

  /// 创建分类
  Future<Category> createCategory({
    required String name,
    int? parentId,
    int? sortOrder,
    String? icon,
  }) async {
    return await _apiService.post(
      ApiEndpoints.categories,
      data: CreateCategoryRequest(
        name: name,
        parent_id: parentId,
        sort_order: sortOrder,
        icon: icon,
      ).toJson(),
      parser: (data) {
        return Category.fromJson(data);
      },
    );
  }

  /// 更新分类
  Future<void> updateCategory({
    required int categoryId,
    String? name,
    int? sortOrder,
    String? icon,
  }) async {
    await _apiService.putNoData(
      ApiEndpoints.updateCategory(categoryId),
      data: UpdateCategoryRequest(
        name: name,
        sort_order: sortOrder,
        icon: icon,
      ).toJson(),
    );
  }

  /// 删除分类
  Future<void> deleteCategory(int categoryId) async {
    await _apiService.deleteNoData(
      ApiEndpoints.category(categoryId),
    );
  }

  /// 根据分类获取商品
  Future<ProductPaginatedResponse> getCategoryProducts({
    required int categoryId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.categoryProducts(categoryId),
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