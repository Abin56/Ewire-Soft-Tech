import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/price_formatter.dart';

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({
    super.key,
    required this.itemCount,
    required this.subtotal,
    required this.savings,
    required this.taxRate,
    required this.tax,
    required this.total,
  });

  final int itemCount;
  final double subtotal;
  final double savings;

  final double taxRate;
  final double tax;
  final double total;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final taxLabel = 'Tax (${(taxRate * 100).toStringAsFixed(1)}%)';

    return Container(
      padding: EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Order Summary',
                style: AppTypography.cardTitle.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              const Spacer(),
              if (savings > 0) _SavedPill(amount: savings),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          _SummaryRow(
            label: 'Subtotal ($itemCount ${itemCount == 1 ? 'item' : 'items'})',
            value: subtotal.asPrice,
          ),
          SizedBox(height: AppSpacing.md),
          const _SummaryRow(
            label: 'Delivery',
            value: 'Free',
            valueColor: AppColors.emerald,
            valueWeight: FontWeight.w700,
          ),
          SizedBox(height: AppSpacing.md),
          _SummaryRow(label: taxLabel, value: tax.asPrice),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Divider(height: 1, color: colors.outline),
          ),
          Row(
            children: [
              Text(
                'Total',
                style: AppTypography.cardTitle.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                total.asPrice,
                style: AppTypography.price.copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.brand(colors.brightness),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SavedPill extends StatelessWidget {
  const _SavedPill({required this.amount});

  final double amount;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = AppColors.brand(brightness);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.brandSurface(brightness),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.sell_outlined, size: 14.r, color: accent),
          SizedBox(width: 5.w),
          Text(
            'You saved ${amount.asPrice}',
            style: AppTypography.caption.copyWith(
              color: accent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.valueWeight,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final FontWeight? valueWeight;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.body.copyWith(color: colors.onSurfaceVariant),
        ),
        const Spacer(),
        Text(
          value,
          style: AppTypography.body.copyWith(
            color: valueColor ?? colors.onSurface,
            fontWeight: valueWeight ?? FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
