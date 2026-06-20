import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../shared/widgets/app_loader.dart';
import '../../../../shared/widgets/cart_badge.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../../../shared/widgets/favorite_button.dart';
import '../../../cart/presentation/cart_feedback.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../data/models/product.dart';
import '../providers/products_provider.dart';
import '../widgets/product_details_section.dart';
import '../widgets/product_gallery.dart';
import '../widgets/product_purchase_bar.dart';
import '../widgets/product_thumbnail_strip.dart';
import '../widgets/product_zoom_view.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({super.key, required this.productId, this.product});

  final int productId;
  final Product? product;

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  final _pageController = PageController();
  int _imageIndex = 0;
  int _colorIndex = 0;
  int _quantity = 1;

  List<String> _imagesFor(Product product) =>
      product.images.isNotEmpty ? product.images : [product.thumbnail];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectImage(int index) {
    setState(() => _imageIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _addToCart(Product product) {
    ref
        .read(cartProvider.notifier)
        .add(
          productId: product.id,
          title: product.title,
          thumbnail: product.thumbnail,
          price: product.discountedPrice,
          quantity: _quantity,
          subtitle: product.subtitle,
          originalPrice: product.hasDiscount ? product.price : null,
          discountPercentage: product.discountPercentage,
          inStock: product.inStock,
        );
    showAddedToCartSnackBar(
      context,
      productTitle: product.title,
      quantity: _quantity,
    );
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openZoom(List<String> images) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (_) => ProductZoomView(url: images[_imageIndex]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provided = widget.product;
    if (provided != null) return _buildContent(context, provided);

    final productAsync = ref.watch(productByIdProvider(widget.productId));
    return productAsync.when(
      data: (product) => _buildContent(context, product),
      loading: () => const Scaffold(body: AppLoader(message: 'Loading product…')),
      error: (error, _) => Scaffold(
        appBar: AppBar(),
        body: ErrorStateWidget(
          message: error is AppException
              ? error.message
              : 'Could not load this product.',
          onRetry: () => ref.invalidate(productByIdProvider(widget.productId)),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Product product) {
    final theme = Theme.of(context);
    final images = _imagesFor(product);
    final lineTotal = product.discountedPrice * _quantity;
    final cartCount = ref.watch(cartProvider).itemCount;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        scrolledUnderElevation: 0,
        actions: [
          const FavoriteButton(withBackground: false),
          CartBadge(
            count: cartCount,
            onTap: () => openCart(context),
          ),
          SizedBox(width: 4.w),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ProductGallery(
              product: product,
              images: images,
              controller: _pageController,
              currentIndex: _imageIndex,
              onPageChanged: (i) => setState(() => _imageIndex = i),
              onZoom: () => _openZoom(images),
              on3DView: () => _toast('3D preview coming soon'),
            ),
          ),
          Transform.translate(
            offset: Offset(0, -20.h),
            child: Container(
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.xl),
                ),
              ),
              padding: EdgeInsets.only(top: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (images.length > 1)
                    ProductThumbnailStrip(
                      images: images,
                      selectedIndex: _imageIndex,
                      onSelected: _selectImage,
                    ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.page,
                      AppSpacing.md,
                      AppSpacing.page,
                      AppSpacing.md,
                    ),
                    child: ProductDetailsSection(
                      product: product,
                      colorIndex: _colorIndex,
                      onColorSelected: (i) => setState(() => _colorIndex = i),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ProductPurchaseBar(
        inStock: product.inStock,
        quantity: _quantity,
        total: lineTotal,
        onIncrement: () => setState(() => _quantity++),
        onDecrement: () =>
            setState(() => _quantity = _quantity > 1 ? _quantity - 1 : 1),
        onAddToCart: product.inStock ? () => _addToCart(product) : null,
      ),
    );
  }
}
