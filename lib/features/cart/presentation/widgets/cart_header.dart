import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({
    super.key,
    required this.itemCount,
    required this.onBack,
    this.onCartTap,
  });

  final int itemCount;
  final VoidCallback onBack;
  final VoidCallback? onCartTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back),
            color: colors.onSurface,
            tooltip: 'Back',
          ),
          SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 6.h),
                Text(
                  'My Cart',
                  style: AppTypography.display.copyWith(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  '$itemCount ${itemCount == 1 ? 'item' : 'items'} in your cart',
                  style: AppTypography.body.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: _CartButton(count: itemCount, onTap: onCartTap),
          ),
        ],
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton({required this.count, this.onTap});

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.sm),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 28.r,
              color: colors.onSurface,
            ),
            if (count > 0)
              Positioned(
                top: -6.h,
                right: -8.w,
                child: Container(
                  padding: EdgeInsets.all(5.r),
                  constraints: BoxConstraints(
                    minWidth: 20.w,
                    minHeight: 20.h,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: AppTypography.caption.copyWith(
                      color: Colors.white,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
