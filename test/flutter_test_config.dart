import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Global test bootstrap — auto-loaded by `flutter test` for every test file.
///
/// The design tokens (`AppSpacing`/`AppRadius`/`AppTypography`) and many widgets
/// use `flutter_screenutil` extensions (`.w`/`.h`/`.r`/`.sp`). In the running
/// app these are initialized by `ScreenUtilInit` at the root, but widget tests
/// pump screens — and build `AppTheme.light` — directly, before any
/// `ScreenUtilInit` runs. Without initialization the extensions throw a
/// `LateInitializationError`.
///
/// We seed ScreenUtil once here against the same 375×812 baseline used in
/// production. Because the seeded device size equals the design size, the scale
/// factor is 1: widgets render at their baseline dimensions, so the existing
/// size/overflow assertions across phone/tablet/landscape stay valid.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Don't hit the network for fonts in tests — it races across the parallel
  // test isolates and makes GoogleFonts-backed widgets/themes flaky. Fall back
  // to the bundled default instead.
  GoogleFonts.config.allowRuntimeFetching = false;

  ScreenUtil.configure(
    data: const MediaQueryData(size: Size(375, 812)),
    designSize: const Size(375, 812),
    minTextAdapt: true,
    splitScreenMode: true,
  );
  await testMain();
}
