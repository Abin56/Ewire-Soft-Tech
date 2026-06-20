import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/network_providers.dart';
import '../../../../core/storage/hive_service.dart';
import '../../../../core/storage/storage_providers.dart';
import '../models/product.dart';

class ProductRepository {
  ProductRepository(this._client, this._hive);

  final ApiClient _client;
  final HiveService _hive;

  Future<List<Product>> getProducts() async {
    final data =
        await _client.get(ApiEndpoints.products) as Map<String, dynamic>;
    final items =
        (data['products'] as List<dynamic>).cast<Map<String, dynamic>>();
    await _hive.setProductsCache(jsonEncode(items));
    return items.map(Product.fromJson).toList();
  }

  Future<Product> getProductById(int id) async {
    final data =
        await _client.get(ApiEndpoints.productById(id)) as Map<String, dynamic>;
    return Product.fromJson(data);
  }

  List<Product>? getCachedProducts() {
    final raw = _hive.getProductsCache();
    if (raw == null) return null;
    final items =
        (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
    return items.map(Product.fromJson).toList();
  }
}

final productRepositoryProvider = Provider<ProductRepository>(
  (ref) => ProductRepository(
    ref.watch(apiClientProvider),
    ref.watch(hiveServiceProvider),
  ),
);
