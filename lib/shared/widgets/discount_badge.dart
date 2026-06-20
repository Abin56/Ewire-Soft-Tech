import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';

class DiscountBadge extends StatelessWidget {
  const DiscountBadge({
    super.key,
    required this.percentage,
    this.dense = false,
  });

  final double percentage;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final color = percentage >= 20 ? AppColors.emerald : AppColors.discount;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8.w : 10.w,
        vertical: dense ? 4.h : 5.h,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(dense ? 8.r : 10.r),
      ),
      child: Text(
        '-${percentage.round()}%',
        style: AppTypography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: dense ? 11.sp : 12.sp,
        ),
      ),
    );
  }
}
