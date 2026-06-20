import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../../shared/widgets/app_network_image.dart';
import '../../../../shared/widgets/quantity_stepper.dart';
import '../../data/models/cart_item.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.outline),
      ),
      padding: EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Thumbnail(url: item.thumbnail),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleRow(title: item.title, onRemove: onRemove),
                if (item.subtitle.isNotEmpty) ...[
                  SizedBox(height: 3.h),
                  Text(
                    item.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
                SizedBox(height: AppSpacing.sm),
                _StockLabel(inStock: item.inStock),
                SizedBox(height: AppSpacing.sm),
                _PriceRow(item: item),
                SizedBox(height: AppSpacing.md),
                _FooterRow(
                  item: item,
                  onIncrement: onIncrement,
                  onDecrement: onDecrement,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 92.r,
      height: 92.r,
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: AppNetworkImage(url: url, borderRadius: AppRadius.sm),
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.title, required this.onRemove});

  final String title;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.cardTitle.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        InkWell(
          onTap: onRemove,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Padding(
            padding: EdgeInsets.all(2.r),
            child: Icon(
              Icons.delete_outline,
              size: 22.r,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _StockLabel extends StatelessWidget {
  const _StockLabel({required this.inStock});

  final bool inStock;

  @override
  Widget build(BuildContext context) {
    return Text(
      inStock ? 'In Stock' : 'Out of Stock',
      style: AppTypography.caption.copyWith(
        fontSize: 13.sp,
        fontWeight: FontWeight.w600,
        color: inStock ? AppColors.emerald : AppColors.discount,
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          item.price.asPrice,
          style: AppTypography.price.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
        if (item.originalPrice != null && item.originalPrice! > item.price) ...[
          SizedBox(width: AppSpacing.sm),
          Padding(
            padding: EdgeInsets.only(bottom: 2.h),
            child: Text(
              item.originalPrice!.asPrice,
              style: AppTypography.body.copyWith(
                color: colors.onSurfaceVariant,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _FooterRow extends StatelessWidget {
  const _FooterRow({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
  });

  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (item.hasDiscount)
          _DiscountPill(percentage: item.discountPercentage),
        const Spacer(),
        QuantityStepper(
          value: item.quantity,
          onIncrement: onIncrement,
          onDecrement: onDecrement,
        ),
      ],
    );
  }
}

class _DiscountPill extends StatelessWidget {
  const _DiscountPill({required this.percentage});

  final double percentage;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.brandSurface(brightness),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        '${percentage.round()}% OFF',
        style: AppTypography.caption.copyWith(
          color: brightness == Brightness.dark
              ? AppColors.brandOnDark
              : AppColors.secondary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
