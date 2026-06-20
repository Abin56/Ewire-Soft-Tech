import 'package:flutter/animation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashConstants {
  SplashConstants._();

  static const String appNamePrefix = 'Shop';
  static const String appNameSuffix = 'Ease';
  static const String tagline = 'Smart Shopping Experience';

  static double get logoSize => 96.r;

  static const Duration animationDuration = Duration(milliseconds: 1700);
  static const Duration holdBeforeExit = Duration(milliseconds: 400);

  static const Interval fadeInterval = Interval(
    0.0,
    0.55,
    curve: Curves.easeOut,
  );

  static const Interval growInterval = Interval(
    0.0,
    0.65,
    curve: Curves.easeOutCubic,
  );

  static const double scaleBegin = 0.85;

  static const Offset slideBegin = Offset(0, 0.08);
}
