import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';

class SuccessBadge extends StatelessWidget {
  const SuccessBadge({
    super.key,
    required this.circle,
    required this.ring,
    required this.check,
    required this.pulse,
  });

  final Animation<double> circle;
  final Animation<double> ring;
  final Animation<double> check;
  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180.r,
      height: 180.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: pulse,
            builder: (context, _) {
              final t = pulse.value;
              return Container(
                width: 150.r + 16.r * t,
                height: 150.r + 16.r * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald.withValues(alpha: 0.06 + 0.05 * t),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: ring,
            builder: (context, _) {
              return Container(
                width: 120.r + 60.r * ring.value,
                height: 120.r + 60.r * ring.value,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald.withValues(
                    alpha: 0.18 * (1 - ring.value),
                  ),
                ),
              );
            },
          ),
          ScaleTransition(
            scale: circle,
            child: Container(
              width: 116.r,
              height: 116.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.emerald, AppColors.primary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 26.r,
                    offset: Offset(0, 12.h),
                  ),
                ],
              ),
            ),
          ),
          ScaleTransition(
            scale: check,
            child: Icon(Icons.check_rounded, size: 64.r, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
