import 'package:store_app_clean_arch/features/products/domain/entities/product_entity.dart';

class ProductModels extends ProductEntity {
  ProductModels({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.category,
    required super.image,
    required super.rate,
    required super.count,
  });
  factory ProductModels.fromjson(Map<String, dynamic> json) {
    final ratingData = json['rating'];
    final rating = ratingData is Map<String, dynamic>
        ? ratingData['rate']
        : ratingData;
    final reviews = json['reviews'] as List<dynamic>? ?? const [];
    final images = json['images'] as List<dynamic>? ?? const [];

    return ProductModels(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      image: json['image'] as String? ??
          json['thumbnail'] as String? ??
          (images.isNotEmpty ? images.first as String : ''),
      rate: (rating as num?)?.toDouble() ?? 0,
      count: ratingData is Map<String, dynamic>
          ? (ratingData['count'] as num?)?.toInt() ?? 0
          : reviews.length,
    );
  }
}
