import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/models/post_models.dart';
import '../../../../core/models/product_models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../features/post_detail/presentation/blocs/post_detail_bloc.dart';
import '../../../../features/post_detail/presentation/pages/post_detail_page.dart';
import '../../../../features/product_detail/data/datasources/product_remote_data_source.dart';
import '../../../../features/product_detail/presentation/pages/product_detail_page.dart';
import '../../../../features/user_profile/domain/repositories/user_repository.dart';
import '../../../../shared/models/product.dart' as shared;
import '../../../../features/auth/domain/repositories/auth_repository.dart';

/// 收藏夹页面 - 展示用户收藏的帖子和商品
class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // 帖子收藏
  List<Post> _collectedPosts = [];
  bool _isLoadingPosts = true;
  String? _postsError;
  int _currentPostsPage = 1;
  bool _hasMorePosts = true;
  
  // 商品收藏
  List<shared.Product> _collectedProducts = [];
  bool _isLoadingProducts = true;
  String? _productsError;
  int _currentProductsPage = 1;
  bool _hasMoreProducts = true;

  late final UserRepository _userRepository;
  late final ProductRemoteDataSource _productDataSource;
  final ScrollController _postsScrollController = ScrollController();
  final ScrollController _productsScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _userRepository = di.getIt<UserRepository>();
    _productDataSource = di.getIt<ProductRemoteDataSource>();
    
    _loadCollectedPosts();
    _loadCollectedProducts();
    
    _postsScrollController.addListener(_onPostsScroll);
    _productsScrollController.addListener(_onProductsScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _postsScrollController.dispose();
    _productsScrollController.dispose();
    super.dispose();
  }

  void _onPostsScroll() {
    if (_postsScrollController.position.pixels >=
        _postsScrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingPosts && _hasMorePosts) {
        _loadMorePosts();
      }
    }
  }

  void _onProductsScroll() {
    if (_productsScrollController.position.pixels >=
        _productsScrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingProducts && _hasMoreProducts) {
        _loadMoreProducts();
      }
    }
  }

  Future<void> _loadCollectedPosts() async {
    // 获取当前用户ID
    final authRepo = di.getIt<AuthRepository>();
    final userResult = await authRepo.getCurrentUser();
    
    String? userId;
    userResult.fold(
      (failure) => null,
      (user) => userId = user?.id,
    );
    
    if (userId == null) {
      setState(() {
        _isLoadingPosts = false;
        _postsError = '请先登录';
      });
      return;
    }

    setState(() {
      _isLoadingPosts = true;
      _postsError = null;
    });

    final result = await _userRepository.getUserCollections(
      userId: userId!,
      page: 1,
      size: AppConstants.defaultPageSize,
    );

    result.fold(
      (failure) {
        setState(() {
          _postsError = '加载失败，请重试';
          _isLoadingPosts = false;
        });
      },
      (posts) {
        setState(() {
          _collectedPosts = posts;
          _isLoadingPosts = false;
          _hasMorePosts = posts.length >= AppConstants.defaultPageSize;
          _currentPostsPage = 1;
        });
      },
    );
  }

  Future<void> _loadMorePosts() async {
    if (_isLoadingPosts || !_hasMorePosts) return;

    final authRepo = di.getIt<AuthRepository>();
    final userResult = await authRepo.getCurrentUser();
    
    String? userId;
    userResult.fold(
      (failure) => null,
      (user) => userId = user?.id,
    );
    
    if (userId == null) return;

    setState(() {
      _isLoadingPosts = true;
    });

    final result = await _userRepository.getUserCollections(
      userId: userId!,
      page: _currentPostsPage + 1,
      size: AppConstants.defaultPageSize,
    );

    result.fold(
      (failure) {
        setState(() {
          _isLoadingPosts = false;
        });
      },
      (posts) {
        setState(() {
          _collectedPosts.addAll(posts);
          _isLoadingPosts = false;
          _hasMorePosts = posts.length >= AppConstants.defaultPageSize;
          _currentPostsPage++;
        });
      },
    );
  }

  Future<void> _loadCollectedProducts() async {
    setState(() {
      _isLoadingProducts = true;
      _productsError = null;
    });

    try {
      final response = await _productDataSource.getCollectedProducts(
        page: 1,
        size: AppConstants.defaultPageSize,
      );
      
      final products = response.products.map((apiProduct) => shared.Product(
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
        _collectedProducts = products;
        _isLoadingProducts = false;
        _hasMoreProducts = response.products.length >= AppConstants.defaultPageSize;
        _currentProductsPage = 1;
      });
    } catch (e) {
      setState(() {
        _productsError = '加载失败，请重试';
        _isLoadingProducts = false;
      });
    }
  }

  Future<void> _loadMoreProducts() async {
    if (_isLoadingProducts || !_hasMoreProducts) return;

    setState(() {
      _isLoadingProducts = true;
    });

    try {
      final response = await _productDataSource.getCollectedProducts(
        page: _currentProductsPage + 1,
        size: AppConstants.defaultPageSize,
      );
      
      final products = response.products.map((apiProduct) => shared.Product(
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
        _collectedProducts.addAll(products);
        _isLoadingProducts = false;
        _hasMoreProducts = response.products.length >= AppConstants.defaultPageSize;
        _currentProductsPage++;
      });
    } catch (e) {
      setState(() {
        _isLoadingProducts = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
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
          '收藏夹',
          style: TextStyle(
            color: labelColor,
            fontSize: AppConstants.fontSizeL,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '帖子'),
            Tab(text: '商品'),
          ],
          labelColor: labelColor,
          indicatorColor: labelColor,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPostsTab(brightness, labelColor),
          _buildProductsTab(brightness, labelColor),
        ],
      ),
    );
  }

  Widget _buildPostsTab(Brightness brightness, Color labelColor) {
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    if (_isLoadingPosts && _collectedPosts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_postsError != null && _collectedPosts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 64, color: secondaryLabelColor),
            const SizedBox(height: 16),
            Text(_postsError!, style: TextStyle(color: secondaryLabelColor)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadCollectedPosts,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_collectedPosts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.bookmark(),
              size: 80,
              color: AppColors.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '暂无收藏的帖子',
              style: TextStyle(
                color: secondaryLabelColor,
                fontSize: AppConstants.fontSizeM,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '浏览帖子时可以收藏喜欢的内容',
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
      onRefresh: _loadCollectedPosts,
      child: GridView.builder(
        controller: _postsScrollController,
        padding: const EdgeInsets.all(AppConstants.spacingS),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.75,
        ),
        itemCount: _collectedPosts.length + (_hasMorePosts ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _collectedPosts.length) {
            return const Center(child: CircularProgressIndicator());
          }
          return _buildPostCard(_collectedPosts[index], brightness, labelColor);
        },
      ),
    );
  }

  Widget _buildPostCard(Post post, Brightness brightness, Color labelColor) {
    final imageUrl = post.images.isNotEmpty ? post.images.first : null;
    final cardColor = AppColors.glassColor(brightness);

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => PostDetailBloc(
                getPostDetail: di.getIt(),
                likePost: di.getIt(),
                unlikePost: di.getIt(),
                collectPost: di.getIt(),
                uncollectPost: di.getIt(),
                followUser: di.getIt(),
                unfollowUser: di.getIt(),
                getComments: di.getIt(),
                createComment: di.getIt(),
              ),
              child: PostDetailPage(postId: post.id.toString()),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
          border: Border.all(
            color: AppColors.separatorColor(brightness),
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图片
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppConstants.radiusM),
                ),
                child: imageUrl != null && imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => Container(
                          color: AppColors.grey200,
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.grey200,
                          child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
                        ),
                      )
                    : Container(
                        color: AppColors.grey200,
                        child: Icon(PhosphorIcons.image(), color: AppColors.grey400),
                      ),
              ),
            ),
            // 信息
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (post.content.isNotEmpty)
                    Text(
                      post.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeS,
                        color: labelColor,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(PhosphorIcons.heart(), size: 12, color: AppColors.grey400),
                      const SizedBox(width: 4),
                      Text(
                        '${post.like_count}',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.grey400,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (post.tags != null && post.tags!.isNotEmpty) ...[
                        Icon(PhosphorIcons.tag(), size: 12, color: AppColors.grey400),
                        const SizedBox(width: 4),
                        Text(
                          '${post.tags!.length}件商品',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.grey400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab(Brightness brightness, Color labelColor) {
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);

    if (_isLoadingProducts && _collectedProducts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_productsError != null && _collectedProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(PhosphorIcons.warningCircle(), size: 64, color: secondaryLabelColor),
            const SizedBox(height: 16),
            Text(_productsError!, style: TextStyle(color: secondaryLabelColor)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadCollectedProducts,
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    if (_collectedProducts.isEmpty) {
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
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadCollectedProducts,
      child: ListView.builder(
        controller: _productsScrollController,
        padding: const EdgeInsets.all(AppConstants.spacingM),
        itemCount: _collectedProducts.length + (_hasMoreProducts ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _collectedProducts.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return _buildProductCard(_collectedProducts[index], brightness, labelColor, secondaryLabelColor);
        },
      ),
    );
  }

  Widget _buildProductCard(
    shared.Product product,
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
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          width: 64,
                          height: 64,
                          color: AppColors.grey200,
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: 64,
                          height: 64,
                          color: AppColors.grey200,
                          child: Icon(PhosphorIcons.image(), color: AppColors.grey400, size: 24),
                        ),
                      )
                    : Container(
                        width: 64,
                        height: 64,
                        color: AppColors.grey200,
                        child: Icon(PhosphorIcons.image(), color: AppColors.grey400, size: 24),
                      ),
              ),
              const SizedBox(width: AppConstants.spacingM),
              // 内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        color: labelColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '¥${product.finalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        if (product.commission != null && product.commission! > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '赚¥${product.commission!.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.orange,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}