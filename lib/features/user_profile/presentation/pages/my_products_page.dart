import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/product.dart';
import '../../../../features/product_detail/presentation/pages/product_detail_page.dart';
import '../../../../features/product_detail/data/datasources/product_remote_data_source.dart';

/// 我的商品页面 - 展示用户收藏的商品列表
class MyProductsPage extends StatefulWidget {
  const MyProductsPage({super.key});

  @override
  State<MyProductsPage> createState() => _MyProductsPageState();
}

class _MyProductsPageState extends State<MyProductsPage> {
  final ProductRemoteDataSource _productDataSource = di.getIt<ProductRemoteDataSource>();
  
  List<Product> _products = [];
  bool _isLoading = true;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMore = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoading && _hasMore) {
        _loadMore();
      }
    }
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _productDataSource.getCollectedProducts(
        page: 1,
        size: AppConstants.defaultPageSize,
      );
      
      // 转换 API Product 模型为共享 Product 模型
      final products = response.products.map((apiProduct) => Product(
        id: apiProduct.id,
        title: apiProduct.title,
        imageUrl: apiProduct.image_url,
        originalPrice: apiProduct.original_price ?? apiProduct.price,
        finalPrice: apiProduct.final_price ?? apiProduct.price,
        commission: apiProduct.commission,
        platform: apiProduct.platform,
        productUrl: apiProduct.click_url,
        salesCount: apiProduct.sales_count,
        rating: apiProduct.rating,
        shopName: apiProduct.shop_name,
      )).toList();
      
      setState(() {
        _products = products;
        _isLoading = false;
        _hasMore = response.products.length >= AppConstants.defaultPageSize;
        _currentPage = 1;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = '加载失败，请重试';
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading || !_hasMore) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await _productDataSource.getCollectedProducts(
        page: _currentPage + 1,
        size: AppConstants.defaultPageSize,
      );
      
      final products = response.products.map((apiProduct) => Product(
        id: apiProduct.id,
        title: apiProduct.title,
        imageUrl: apiProduct.image_url,
        originalPrice: apiProduct.original_price ?? apiProduct.price,
        finalPrice: apiProduct.final_price ?? apiProduct.price,
        commission: apiProduct.commission,
        platform: apiProduct.platform,
        productUrl: apiProduct.click_url,
        salesCount: apiProduct.sales_count,
        rating: apiProduct.rating,
        shopName: apiProduct.shop_name,
      )).toList();
      
      setState(() {
        _products.addAll(products);
        _isLoading = false;
        _hasMore = response.products.length >= AppConstants.defaultPageSize;
        _currentPage++;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('加载更多失败')),
        );
      }
    }
  }

  Future<void> _uncollectProduct(Product product) async {
    try {
      await _productDataSource.uncollectProduct(int.parse(product.id));
      setState(() {
        _products.removeWhere((p) => p.id == product.id);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('已取消收藏')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('操作失败，请重试')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final bgColor = AppColors.backgroundColor(brightness);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIcons.caretLeft(), color: labelColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '我的商品',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          if (_products.isNotEmpty)
            TextButton(
              onPressed: () {
                // TODO: 管理商品
              },
              child: Text(
                '管理',
                style: TextStyle(
                  color: secondaryLabelColor,
                  fontSize: AppConstants.fontSizeM,
                ),
              ),
            ),
        ],
      ),
      body: _buildBody(brightness, labelColor, secondaryLabelColor),
    );
  }

  Widget _buildBody(Brightness brightness, Color labelColor, Color secondaryLabelColor) {
    if (_isLoading && _products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null && _products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 64, color: secondaryLabelColor),
            const SizedBox(height: 16),
            Text(_errorMessage!, style: TextStyle(color: secondaryLabelColor)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadProducts,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.shoppingBag(),
              size: 80,
              color: AppColors.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '暂无收藏的商品',
              style: TextStyle(
                color: secondaryLabelColor,
                fontSize: AppConstants.fontSizeM,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '浏览帖子时可以收藏喜欢的商品',
              style: TextStyle(
                color: AppColors.grey400,
                fontSize: AppConstants.fontSizeS,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadProducts,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(AppConstants.spacingM),
        itemCount: _products.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _products.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return _buildProductCard(_products[index], brightness, labelColor, secondaryLabelColor);
        },
      ),
    );
  }

  Widget _buildProductCard(
    Product product,
    Brightness brightness,
    Color labelColor,
    Color secondaryLabelColor,
  ) {
    final cardColor = AppColors.glassColor(brightness);
    final borderColor = AppColors.separatorColor(brightness);

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(color: borderColor, width: 0.5),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailPage(product: product),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 商品图片
              ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
                child: product.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: product.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          width: 80,
                          height: 80,
                          color: AppColors.grey200,
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: 80,
                          height: 80,
                          color: AppColors.grey200,
                          child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
                        ),
                      )
                    : Container(
                        width: 80,
                        height: 80,
                        color: AppColors.grey200,
                        child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
                      ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              // 商品信息
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 平台标签
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: product.platform == 'taobao' 
                            ? AppColors.accent.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        product.platform == 'taobao' ? '淘宝' : (product.platform == 'jd' ? '京东' : '其他'),
                        style: TextStyle(
                          fontSize: 10,
                          color: product.platform == 'taobao' 
                              ? AppColors.accent
                              : Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    // 标题
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        fontWeight: FontWeight.w500,
                        color: labelColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // 价格
                    Row(
                      children: [
                        Text(
                          '¥${product.finalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        if (product.originalPrice > product.finalPrice) ...[
                          const SizedBox(width: 6),
                          Text(
                            '¥${product.originalPrice.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: secondaryLabelColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                        const Spacer(),
                        // 佣金
                        if (product.commission != null && product.commission! > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '赚¥${product.commission!.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // 店铺和销量
                    Row(
                      children: [
                        if (product.shopName != null && product.shopName!.isNotEmpty) ...[
                          Icon(PhosphorIcons.storefront(), size: 12, color: secondaryLabelColor),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              product.shopName!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: AppConstants.fontSizeS,
                                color: secondaryLabelColor,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(width: 8),
                        Text(
                          '销量 ${product.salesCount}',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeS,
                            color: secondaryLabelColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // 取消收藏按钮
              IconButton(
                icon: Icon(
                  PhosphorIcons.heart(PhosphorIconsStyle.fill),
                  color: Colors.red,
                  size: 20,
                ),
                onPressed: () => _showUncollectDialog(product),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showUncollectDialog(Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('取消收藏'),
        content: Text('确定要取消收藏「${product.title.length > 20 ? '${product.title.substring(0, 20)}...' : product.title}」吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _uncollectProduct(product);
            },
            child: const Text('确定', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}