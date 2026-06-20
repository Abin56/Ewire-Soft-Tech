import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/widgets/shimmer/shimmer_box.dart';
import 'product_card.dart';

class ProductsGridShimmer extends StatelessWidget {
  const ProductsGridShimmer({
    super.key,
    this.padding,
    this.shrinkWrap = false,
    this.itemCount = 6,
  });

  final EdgeInsetsGeometry? padding;

  final bool shrinkWrap;

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: padding ?? EdgeInsets.all(16.r),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: shrinkWrap,
      gridDelegate: productsGridDelegate,
      itemCount: itemCount,
      itemBuilder: (context, index) => const _CardSkeleton(),
    );
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: ShimmerBox(borderRadius: 16.r)),
        SizedBox(height: 10.h),
        ShimmerBox(width: double.infinity, height: 12.h),
        SizedBox(height: 8.h),
        ShimmerBox(width: 80.w, height: 12.h),
        SizedBox(height: 10.h),
        ShimmerBox(height: 34.h, borderRadius: 10.r),
      ],
    );
  }
}
