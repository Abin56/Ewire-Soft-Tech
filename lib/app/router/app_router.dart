import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/cart/presentation/pages/checkout_success_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/products/data/models/product.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splashPath,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        name: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.productsPath,
        name: AppRoutes.products,
        builder: (context, state) => const ProductListPage(),
      ),
      GoRoute(
        path: AppRoutes.productDetailPath,
        name: AppRoutes.productDetail,
        builder: (context, state) {
          final product = state.extra is Product
              ? state.extra as Product
              : null;
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return ProductDetailPage(productId: id, product: product);
        },
      ),
      GoRoute(
        path: AppRoutes.cartPath,
        name: AppRoutes.cart,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: AppRoutes.checkoutSuccessPath,
        name: AppRoutes.checkoutSuccess,
        builder: (context, state) {
          final amount = state.extra is double ? state.extra as double : 0.0;
          return CheckoutSuccessPage(amount: amount);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(child: Text('No route for ${state.uri}')),
    ),
  );
});
