import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/price_formatter.dart';

class CheckoutReceiptCard extends StatelessWidget {
  const CheckoutReceiptCard({
    super.key,
    required this.amount,
    required this.orderId,
  });

  final double amount;
  final String orderId;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          _ReceiptRow(label: 'Amount Paid', value: amount.asPrice, emphasize: true),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Divider(height: 1, color: colors.outline),
          ),
          _ReceiptRow(label: 'Order ID', value: orderId),
          SizedBox(height: AppSpacing.md),
          const _ReceiptRow(label: 'Payment Method', value: 'Visa •••• 4242'),
        ],
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.body.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        SizedBox(width: AppSpacing.md),
        Text(
          value,
          style: emphasize
              ? AppTypography.price.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.brand(colors.brightness),
                )
              : AppTypography.body.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }
}
