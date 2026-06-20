import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String settingsBox = 'settings_box';
  static const String cartBox = 'cart_box';

  static const String _themeModeKey = 'theme_mode';
  static const String _productsCacheKey = 'products_cache';

  late final Box _settings;

  Future<void> init() async {
    await Hive.initFlutter();
    _settings = await Hive.openBox(settingsBox);
  }

  String? getThemeMode() => _settings.get(_themeModeKey) as String?;

  Future<void> setThemeMode(String mode) => _settings.put(_themeModeKey, mode);

  String? getProductsCache() => _settings.get(_productsCacheKey) as String?;

  Future<void> setProductsCache(String json) =>
      _settings.put(_productsCacheKey, json);
}
