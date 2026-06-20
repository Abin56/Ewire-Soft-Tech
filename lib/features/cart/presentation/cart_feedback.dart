import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import 'widgets/added_to_cart_toast.dart';

bool _isOnCart(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.path == AppRoutes.cartPath;

void openCart(BuildContext context) {
  final router = GoRouter.of(context);
  if (_isOnCart(router)) return;
  router.pushNamed(AppRoutes.cart);
}

void showAddedToCartSnackBar(
  BuildContext context, {
  required String productTitle,
  int quantity = 1,
}) {
  HapticFeedback.selectionClick();

  final router = GoRouter.of(context);
  final messenger = ScaffoldMessenger.of(context);

  final label = quantity > 1 ? '$quantity × $productTitle' : productTitle;

  void viewCart() {
    messenger.hideCurrentSnackBar();
    if (!_isOnCart(router)) router.pushNamed(AppRoutes.cart);
  }

  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(
          seconds: AddedToCartToast.countdownSeconds + 1,
        ),
        dismissDirection: DismissDirection.horizontal,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 12.h),
        content: AddedToCartToast(
          label: label,
          onViewCart: viewCart,
          onTimeout: () => messenger.hideCurrentSnackBar(),
        ),
      ),
    );
}
