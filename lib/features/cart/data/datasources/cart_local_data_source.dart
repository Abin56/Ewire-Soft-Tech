import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/cart_item.dart';

class CartLocalDataSource {
  CartLocalDataSource(this._box);

  final Box<CartItem> _box;

  List<CartItem> readAll() => _box.values.toList();

  Future<void> saveAll(List<CartItem> items) async {
    await _box.clear();
    await _box.addAll(items);
  }
}

final cartBoxProvider = Provider<Box<CartItem>>(
  (ref) => throw UnimplementedError(
    'cartBoxProvider must be overridden in main() with an opened cart box',
  ),
);

final cartLocalDataSourceProvider = Provider<CartLocalDataSource>(
  (ref) => CartLocalDataSource(ref.watch(cartBoxProvider)),
);
