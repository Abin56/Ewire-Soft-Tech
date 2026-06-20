import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../shared/widgets/rating_badge.dart';
import '../../data/models/product.dart';
import 'category_label.dart';
import 'color_selector.dart';
import 'product_highlights_row.dart';
import 'product_price_row.dart';

class ProductDetailsSection extends StatelessWidget {
  const ProductDetailsSection({
    super.key,
    required this.product,
    required this.colorIndex,
    required this.onColorSelected,
  });

  final Product product;
  final int colorIndex;
  final ValueChanged<int> onColorSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryLabel(label: product.category),
        SizedBox(height: AppSpacing.sm),
        Text(
          product.title,
          style: AppTypography.sectionTitle.copyWith(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: colors.onSurface,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        _RatingStockRow(product: product),
        SizedBox(height: AppSpacing.md),
        ProductPriceRow(product: product),
        SizedBox(height: AppSpacing.md),
        Text(
          product.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.body.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        if (product.highlights.isNotEmpty) ...[
          SizedBox(height: AppSpacing.md),
          ProductHighlightsRow(highlights: product.highlights),
        ],
        if (product.colors.isNotEmpty) ...[
          SizedBox(height: AppSpacing.lg),
          Text.rich(
            TextSpan(
              text: 'Color: ',
              style: AppTypography.cardTitle.copyWith(
                color: colors.onSurfaceVariant,
              ),
              children: [
                TextSpan(
                  text: product.colors[colorIndex].name,
                  style: AppTypography.cardTitle.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          ColorSelector(
            colors: product.colors,
            selectedIndex: colorIndex,
            onSelected: onColorSelected,
          ),
        ],
      ],
    );
  }
}

class _RatingStockRow extends StatelessWidget {
  const _RatingStockRow({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final inStock = product.inStock;
    final stockColor = inStock ? AppColors.success : AppColors.discount;

    return Row(
      children: [
        Flexible(
          child: RatingBadge(
            rating: product.rating,
            reviewCount: product.reviewCount,
            iconSize: 20,
            style: AppTypography.body.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Icon(
          inStock ? Icons.check_circle_rounded : Icons.cancel_rounded,
          size: 16.r,
          color: stockColor,
        ),
        SizedBox(width: 4.w),
        Text(
          inStock ? 'In Stock' : 'Out of stock',
          style: AppTypography.caption.copyWith(
            color: stockColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
