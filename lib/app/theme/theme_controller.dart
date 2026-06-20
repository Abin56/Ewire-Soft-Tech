import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/hive_service.dart';
import '../../core/storage/storage_providers.dart';

class ThemeController extends Notifier<ThemeMode> {
  HiveService get _hive => ref.read(hiveServiceProvider);

  @override
  ThemeMode build() => _decode(_hive.getThemeMode());

  Future<void> toggle() {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    return setMode(next);
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await _hive.setThemeMode(mode.name);
  }

  ThemeMode _decode(String? value) => ThemeMode.values.firstWhere(
    (m) => m.name == value,
    orElse: () => ThemeMode.light,
  );
}

final themeControllerProvider = NotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);
