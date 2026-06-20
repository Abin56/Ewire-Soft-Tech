import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';

class AddedToCartToast extends StatefulWidget {
  const AddedToCartToast({
    super.key,
    required this.label,
    required this.onViewCart,
    required this.onTimeout,
  });

  static const int countdownSeconds = 3;

  final String label;
  final VoidCallback onViewCart;
  final VoidCallback onTimeout;

  @override
  State<AddedToCartToast> createState() => _AddedToCartToastState();
}

class _AddedToCartToastState extends State<AddedToCartToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _firedTimeout = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          vsync: this,
          duration: const Duration(seconds: AddedToCartToast.countdownSeconds),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed && !_firedTimeout) {
            _firedTimeout = true;
            widget.onTimeout();
          }
        });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final remainingFraction = 1 - _controller.value;

          return Container(
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: AppColors.emerald.withValues(
                  alpha: isDark ? 0.40 : 0.22,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(
                    alpha: isDark ? 0.45 : 0.14,
                  ),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg - 1),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: remainingFraction.clamp(0.0, 1.0),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.emerald.withValues(
                                  alpha: isDark ? 0.55 : 0.32,
                                ),
                                AppColors.emerald.withValues(
                                  alpha: isDark ? 0.32 : 0.16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  child!,
                ],
              ),
            ),
          );
        },
        child: _ToastRow(
          label: widget.label,
          isDark: isDark,
          colors: colors,
          onViewCart: widget.onViewCart,
          controller: _controller,
        ),
      ),
    );
  }
}

class _ToastRow extends StatelessWidget {
  const _ToastRow({
    required this.label,
    required this.isDark,
    required this.colors,
    required this.onViewCart,
    required this.controller,
  });

  final String label;
  final bool isDark;
  final ColorScheme colors;
  final VoidCallback onViewCart;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          _ToastCheckBadge(isDark: isDark),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Added to cart',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w500,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          _CountdownRing(controller: controller, colors: colors),
          SizedBox(width: 4.w),
          TextButton(
            onPressed: onViewCart,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.emerald,
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              textStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700),
            ),
            child: const Text('View'),
          ),
        ],
      ),
    );
  }
}

class _ToastCheckBadge extends StatelessWidget {
  const _ToastCheckBadge({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.4, end: 1),
      duration: const Duration(milliseconds: 400),
      curve: Curves.elasticOut,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Container(
        width: 42.r,
        height: 42.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.emerald.withValues(alpha: isDark ? 0.22 : 0.12),
        ),
        child: Icon(Icons.check_rounded, color: AppColors.emerald, size: 24.r),
      ),
    );
  }
}

class _CountdownRing extends StatelessWidget {
  const _CountdownRing({required this.controller, required this.colors});

  final AnimationController controller;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final remainingFraction = 1 - controller.value;
        final secondsLeft = (remainingFraction * AddedToCartToast.countdownSeconds)
            .ceil()
            .clamp(0, AddedToCartToast.countdownSeconds);

        return SizedBox(
          width: 30.r,
          height: 30.r,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: remainingFraction,
                  strokeWidth: 3,
                  color: AppColors.emerald,
                  backgroundColor: colors.onSurfaceVariant.withValues(
                    alpha: 0.15,
                  ),
                ),
              ),
              Text(
                '$secondsLeft',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
