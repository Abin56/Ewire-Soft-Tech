import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/cart_local_data_source.dart';
import '../../data/models/cart_item.dart';

class CartState extends Equatable {
  const CartState({this.items = const []});

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;

  int get itemCount => items.length;

  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);

  double get total => items.fold(0.0, (sum, item) => sum + item.lineTotal);

  CartState copyWith({List<CartItem>? items}) =>
      CartState(items: items ?? this.items);

  @override
  List<Object?> get props => [items];
}

class CartNotifier extends Notifier<CartState> {
  CartLocalDataSource get _local => ref.read(cartLocalDataSourceProvider);

  @override
  CartState build() => CartState(items: _local.readAll());

  void add({
    required int productId,
    required String title,
    required String thumbnail,
    required double price,
    int quantity = 1,
    String subtitle = '',
    double? originalPrice,
    double discountPercentage = 0,
    bool inStock = true,
  }) {
    final items = [...state.items];
    final index = items.indexWhere((i) => i.productId == productId);
    if (index >= 0) {
      items[index] = items[index].copyWith(
        quantity: items[index].quantity + quantity,
      );
    } else {
      items.add(
        CartItem(
          productId: productId,
          title: title,
          thumbnail: thumbnail,
          price: price,
          quantity: quantity,
          subtitle: subtitle,
          originalPrice: originalPrice,
          discountPercentage: discountPercentage,
          inStock: inStock,
        ),
      );
    }
    _commit(items);
  }

  void increment(int productId) => _changeQuantity(productId, 1);

  void decrement(int productId) => _changeQuantity(productId, -1);

  void remove(int productId) {
    _commit(state.items.where((i) => i.productId != productId).toList());
  }

  void clear() => _commit(const []);

  void _changeQuantity(int productId, int delta) {
    final items = [...state.items];
    final index = items.indexWhere((i) => i.productId == productId);
    if (index < 0) return;

    final newQuantity = items[index].quantity + delta;
    if (newQuantity <= 0) {
      items.removeAt(index);
    } else {
      items[index] = items[index].copyWith(quantity: newQuantity);
    }
    _commit(items);
  }

  void _commit(List<CartItem> items) {
    state = state.copyWith(items: items);
    unawaited(_local.saveAll(items));
  }
}

final cartProvider = NotifierProvider<CartNotifier, CartState>(
  CartNotifier.new,
);
