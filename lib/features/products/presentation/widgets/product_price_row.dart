import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../data/models/product.dart';

class ProductPriceRow extends StatelessWidget {
  const ProductPriceRow({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10.w,
      runSpacing: 2.h,
      children: [
        Text(
          product.discountedPrice.asPriceCompact,
          style: AppTypography.display.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (product.hasDiscount) ...[
          Text(
            product.price.asPriceCompact,
            style: AppTypography.cardTitle.copyWith(
              color: colors.onSurfaceVariant,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          Text(
            '(${product.discountPercentage.round()}% OFF)',
            style: AppTypography.cardTitle.copyWith(
              color: AppColors.discount,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
    );
  }
}
