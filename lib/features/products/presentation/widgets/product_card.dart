import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../../shared/widgets/app_network_image.dart';
import '../../../../shared/widgets/discount_badge.dart';
import '../../../../shared/widgets/favorite_button.dart';
import '../../../../shared/widgets/rating_badge.dart';
import '../../data/models/product.dart';

SliverGridDelegateWithMaxCrossAxisExtent get productsGridDelegate =>
    SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 230.w,
      mainAxisSpacing: AppSpacing.grid,
      crossAxisSpacing: AppSpacing.grid,
      childAspectRatio: 0.66,
    );

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: colors.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _ImageWell(product: product)),
              Padding(
                padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 12.h),
                child: _Details(product: product),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImageWell extends StatelessWidget {
  const _ImageWell({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: Colors.white),
        Hero(
          tag: 'product-image-${product.id}',
          child: Padding(
            padding: EdgeInsets.all(14.r),
            child: AppNetworkImage(url: product.thumbnail, fit: BoxFit.contain),
          ),
        ),
        if (product.hasDiscount)
          Positioned(
            top: 10.h,
            left: 10.w,
            child: DiscountBadge(
              percentage: product.discountPercentage,
              dense: true,
            ),
          ),
        Positioned(top: 6.h, right: 6.w, child: FavoriteButton(size: 18.r)),
      ],
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.cardTitle.copyWith(
            color: colors.onSurface,
            fontSize: 14.5.sp,
          ),
        ),
        if (product.subtitle.isNotEmpty) ...[
          SizedBox(height: 2.h),
          Text(
            product.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.caption.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
        SizedBox(height: 7.h),
        RatingBadge(
          rating: product.rating,
          reviewCount: product.reviewCount,
          iconSize: 15,
          compactReviews: true,
          style: AppTypography.caption.copyWith(color: colors.onSurfaceVariant),
        ),
        SizedBox(height: 8.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      product.discountedPrice.asPrice,
                      maxLines: 1,
                      style: AppTypography.price.copyWith(
                        color: colors.onSurface,
                        fontSize: 16.sp,
                      ),
                    ),
                    if (product.hasDiscount) ...[
                      SizedBox(width: 5.w),
                      Text(
                        product.price.asPrice,
                        maxLines: 1,
                        style: AppTypography.caption.copyWith(
                          color: colors.onSurfaceVariant,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(width: 6.w),
            Text(
              product.inStock ? 'In Stock' : 'Sold out',
              maxLines: 1,
              style: AppTypography.caption.copyWith(
                color: product.inStock ? AppColors.emerald : AppColors.discount,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
