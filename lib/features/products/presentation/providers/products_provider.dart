import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/product.dart';
import '../../data/repositories/product_repository.dart';

class ProductsNotifier extends AsyncNotifier<List<Product>> {
  @override
  Future<List<Product>> build() {
    return ref.watch(productRepositoryProvider).getProducts();
  }

  void showCached() {
    final cached = ref.read(productRepositoryProvider).getCachedProducts();
    if (cached != null && cached.isNotEmpty) {
      state = AsyncData(cached);
    }
  }

  int get cachedCount =>
      ref.read(productRepositoryProvider).getCachedProducts()?.length ?? 0;
}

final productsProvider = AsyncNotifierProvider<ProductsNotifier, List<Product>>(
  ProductsNotifier.new,
);

final productSearchQueryProvider = StateProvider<String>((ref) => '');

final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final query = ref.watch(productSearchQueryProvider).trim().toLowerCase();
  final products = ref.watch(productsProvider);

  if (query.isEmpty) return products;

  return products.whenData(
    (list) => list.where((p) {
      return p.title.toLowerCase().contains(query) ||
          (p.brand?.toLowerCase().contains(query) ?? false) ||
          p.category.toLowerCase().contains(query);
    }).toList(),
  );
});

final productByIdProvider = FutureProvider.family<Product, int>((ref, id) {
  return ref.watch(productRepositoryProvider).getProductById(id);
});
