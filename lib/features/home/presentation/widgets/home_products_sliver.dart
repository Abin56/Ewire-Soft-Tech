import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../../../shared/widgets/offline_state.dart';
import '../../../products/data/models/product.dart';
import '../../../products/presentation/providers/products_provider.dart';
import '../../../products/presentation/widgets/product_card.dart';
import '../../../products/presentation/widgets/products_grid_shimmer.dart';
import '../../data/home_models.dart';

class HomeProductsSliver extends ConsumerWidget {
  const HomeProductsSliver({
    super.key,
    required this.query,
    required this.category,
    required this.onOpenProduct,
  });

  final String query;
  final HomeCategory category;
  final ValueChanged<Product> onOpenProduct;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(productsProvider)
        .when(
          loading: _loadingSliver,
          error: (error, _) => _errorSliver(ref, error),
          data: _dataSliver,
        );
  }

  Widget _loadingSliver() => SliverToBoxAdapter(
    child: ProductsGridShimmer(
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
    ),
  );

  Widget _errorSliver(WidgetRef ref, Object error) {
    final notifier = ref.read(productsProvider.notifier);
    final savedCount = notifier.cachedCount;
    final isOffline = error is AppException && error.isConnectionError;

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: isOffline
            ? OfflineState(
                onRetry: () => ref.invalidate(productsProvider),
                onShowSaved: savedCount > 0 ? notifier.showCached : null,
                savedCount: savedCount > 0 ? savedCount : null,
              )
            : ErrorStateWidget(
                message: error is AppException
                    ? error.message
                    : 'Could not load products. Please try again.',
                onRetry: () => ref.invalidate(productsProvider),
              ),
      ),
    );
  }

  Widget _dataSliver(List<Product> all) {
    final products = _applyFilter(all);

    if (products.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 48.h),
          child: const EmptyStateWidget(
            icon: Icons.search_off_rounded,
            title: 'No products found',
            message: 'Try a different search or category.',
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.page,
        0,
        AppSpacing.page,
        AppSpacing.page + ScreenUtil().bottomBarHeight,
      ),
      sliver: SliverGrid.builder(
        gridDelegate: productsGridDelegate,
        itemCount: products.length,
        itemBuilder: (context, i) => ProductCard(
          product: products[i],
          onTap: () => onOpenProduct(products[i]),
        ),
      ),
    );
  }

  List<Product> _applyFilter(List<Product> all) {
    final q = query.trim().toLowerCase();
    return all.where((p) {
      final matchesCategory =
          q.isNotEmpty ||
          category.isAll ||
          p.category.toLowerCase() == category.category.toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.subtitle.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          (p.brand?.toLowerCase().contains(q) ?? false);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}
