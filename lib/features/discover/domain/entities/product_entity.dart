import 'package:equatable/equatable.dart';

/// 商品实体
class ProductEntity extends Equatable {
  final int id;
  final String platform;
  final String platformProductId;
  final String title;
  final String imageUrl;
  final double price;
  final double? originalPrice;
  final double? finalPrice;
  final double? commission;
  final double? commissionRate;
  final double? couponAmount;
  final String? couponUrl;
  final String? clickUrl;
  final String originalUrl;
  final int? salesCount;
  final double? rating;
  final String? shopName;
  final int? categoryId;
  final bool isCollected;
  final DateTime createdAt;

  const ProductEntity({
    required this.id,
    required this.platform,
    required this.platformProductId,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.originalPrice,
    this.finalPrice,
    this.commission,
    this.commissionRate,
    this.couponAmount,
    this.couponUrl,
    this.clickUrl,
    required this.originalUrl,
    this.salesCount,
    this.rating,
    this.shopName,
    this.categoryId,
    this.isCollected = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        platform,
        platformProductId,
        title,
        imageUrl,
        price,
        originalPrice,
        finalPrice,
        commission,
        commissionRate,
        couponAmount,
        couponUrl,
        clickUrl,
        originalUrl,
        salesCount,
        rating,
        shopName,
        categoryId,
        isCollected,
        createdAt,
      ];
}