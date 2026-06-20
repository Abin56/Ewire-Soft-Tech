import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/quantity_stepper.dart';

class ProductPurchaseBar extends StatelessWidget {
  const ProductPurchaseBar({
    super.key,
    required this.inStock,
    required this.quantity,
    required this.total,
    required this.onIncrement,
    required this.onDecrement,
    required this.onAddToCart,
  });

  final bool inStock;
  final int quantity;
  final double total;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback? onAddToCart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: theme.colorScheme.outline)),
      ),
      child: SafeArea(
        minimum: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            QuantityStepper(
              value: quantity,
              onIncrement: onIncrement,
              onDecrement: onDecrement,
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                label: inStock
                    ? 'Add to Cart  •  ${total.asPriceCompact}'
                    : 'Out of Stock',
                icon: inStock ? Icons.shopping_cart_outlined : null,
                onPressed: onAddToCart,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
