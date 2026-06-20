import 'package:equatable/equatable.dart';

class ProductColor extends Equatable {
  const ProductColor({required this.name, required this.hex});

  final String name;
  final int hex;

  factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
    name: json['name'] as String? ?? '',
    hex: (json['hex'] as num?)?.toInt() ?? 0xFF000000,
  );

  @override
  List<Object?> get props => [name, hex];
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    this.subtitle = '',
    this.salePrice,
    this.reviewCount = 0,
    this.highlights = const [],
    this.colors = const [],
  });

  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String? brand;
  final String category;
  final String thumbnail;
  final List<String> images;

  final String subtitle;

  final List<String> highlights;

  final List<ProductColor> colors;

  final double? salePrice;

  final int reviewCount;

  double get discountedPrice =>
      salePrice ?? (price - (price * discountPercentage / 100));

  bool get hasDiscount => discountPercentage > 0;

  bool get inStock => stock > 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: json['brand'] as String?,
      category: json['category'] as String? ?? '',
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)?.cast<String>() ?? const [],
      subtitle: json['subtitle'] as String? ?? '',
      highlights:
          (json['highlights'] as List<dynamic>?)?.cast<String>() ?? const [],
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => ProductColor.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      reviewCount:
          (json['reviewCount'] as num?)?.toInt() ??
          (json['reviews'] as List<dynamic>?)?.length ??
          0,
    );
  }

  @override
  List<Object?> get props => [id];
}
