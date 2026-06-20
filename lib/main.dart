import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import 'app/app.dart';
import 'core/storage/hive_service.dart';
import 'core/storage/storage_providers.dart';
import 'features/cart/data/datasources/cart_local_data_source.dart';
import 'features/cart/data/models/cart_item.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final hiveService = HiveService();
  await hiveService.init();

  if (!Hive.isAdapterRegistered(CartItemAdapter().typeId)) {
    Hive.registerAdapter(CartItemAdapter());
  }
  final cartBox = await Hive.openBox<CartItem>(HiveService.cartBox);

  runApp(
    ProviderScope(
      overrides: [
        hiveServiceProvider.overrideWithValue(hiveService),
        cartBoxProvider.overrideWithValue(cartBox),
      ],
      child: const App(),
    ),
  );
}
