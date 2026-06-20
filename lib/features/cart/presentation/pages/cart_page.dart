import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/network/connectivity_provider.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../data/models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_header.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/checkout_bar.dart';
import '../widgets/no_connection_sheet.dart';
import '../widgets/order_summary_card.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  static const double _taxRate = 0.027;

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(AppRoutes.products);
    }
  }

  Future<void> _checkout(
    BuildContext context,
    WidgetRef ref,
    double total,
  ) async {
    final online = await checkOnline();
    if (!context.mounted) return;
    if (!online) {
      final reconnected = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const NoConnectionSheet(),
      );
      if (reconnected != true || !context.mounted) return;
    }
    ref.read(cartProvider.notifier).clear();
    context.pushReplacementNamed(AppRoutes.checkoutSuccess, extra: total);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);
    final items = cart.items;
    final isEmpty = items.isEmpty;

    final subtotal = cart.total;
    final savings = items.fold<double>(0, (sum, i) => sum + i.lineSavings);
    final tax = subtotal * _taxRate;
    final total = subtotal + tax;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CartHeader(
              itemCount: items.length,
              onBack: () => _goBack(context),
            ),
            Expanded(
              child: isEmpty
                  ? EmptyStateWidget(
                      icon: Icons.shopping_cart_outlined,
                      title: 'Your cart is empty',
                      message:
                          'Browse the catalog and add items to see them here.',
                      actionLabel: 'Browse products',
                      onAction: () => _goBack(context),
                    )
                  : _CartList(
                      items: items,
                      onIncrement: (i) =>
                          notifier.increment(items[i].productId),
                      onDecrement: (i) =>
                          notifier.decrement(items[i].productId),
                      onRemove: (i) => notifier.remove(items[i].productId),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: isEmpty
          ? null
          : _CartFooter(
              itemCount: items.length,
              subtotal: subtotal,
              savings: savings,
              taxRate: _taxRate,
              tax: tax,
              total: total,
              onCheckout: () => _checkout(context, ref, total),
            ),
    );
  }
}

class _CartList extends StatelessWidget {
  const _CartList({
    required this.items,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final List<CartItem> items;
  final ValueChanged<int> onIncrement;
  final ValueChanged<int> onDecrement;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
      itemBuilder: (context, i) => CartItemCard(
        item: items[i],
        onIncrement: () => onIncrement(i),
        onDecrement: () => onDecrement(i),
        onRemove: () => onRemove(i),
      ),
    );
  }
}

class _CartFooter extends StatelessWidget {
  const _CartFooter({
    required this.itemCount,
    required this.subtotal,
    required this.savings,
    required this.taxRate,
    required this.tax,
    required this.total,
    required this.onCheckout,
  });

  final int itemCount;
  final double subtotal;
  final double savings;
  final double taxRate;
  final double tax;
  final double total;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.outline)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              0,
            ),
            child: OrderSummaryCard(
              itemCount: itemCount,
              subtotal: subtotal,
              savings: savings,
              taxRate: taxRate,
              tax: tax,
              total: total,
            ),
          ),
          CheckoutBar(onCheckout: onCheckout),
        ],
      ),
    );
  }
}
