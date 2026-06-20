import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/cart_badge.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../../../shared/widgets/search_bar_widget.dart';
import '../../../cart/presentation/cart_feedback.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/products_grid_shimmer.dart';

class ProductListPage extends ConsumerStatefulWidget {
  const ProductListPage({super.key});

  @override
  ConsumerState<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends ConsumerState<ProductListPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    ref.read(productSearchQueryProvider.notifier).state = value;
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(filteredProductsProvider);
    final cartCount = ref.watch(cartProvider).itemCount;

    return AppScaffold(
      title: 'All Products',
      actions: [
        CartBadge(
          count: cartCount,
          onTap: () => openCart(context),
        ),
        SizedBox(width: 4.w),
      ],
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
            child: SearchBarWidget(
              controller: _searchController,
              hintText: 'Search products, brands…',
              onChanged: _onQueryChanged,
              onClear: () => _onQueryChanged(''),
            ),
          ),
          Expanded(
            child: productsAsync.when(
              loading: () => const ProductsGridShimmer(),
              error: (error, _) => ErrorStateWidget(
                message: error is AppException
                    ? error.message
                    : 'Could not load products. Please try again.',
                onRetry: () => ref.invalidate(productsProvider),
              ),
              data: (products) {
                if (products.isEmpty) {
                  return const EmptyStateWidget(
                    icon: Icons.search_off,
                    title: 'No matching products',
                    message: 'Try a different search term.',
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref.refresh(productsProvider.future),
                  child: GridView.builder(
                    padding: EdgeInsets.all(16.r),
                    gridDelegate: productsGridDelegate,
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        onTap: () => context.pushNamed(
                          AppRoutes.productDetail,
                          pathParameters: {'id': '${product.id}'},
                          extra: product,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
