import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../shared/widgets/app_network_image.dart';
import '../../../../shared/widgets/discount_badge.dart';
import '../../data/models/product.dart';

class ProductGallery extends StatelessWidget {
  const ProductGallery({
    super.key,
    required this.product,
    required this.images,
    required this.controller,
    required this.currentIndex,
    required this.onPageChanged,
    required this.onZoom,
    required this.on3DView,
  });

  final Product product;
  final List<String> images;
  final PageController controller;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onZoom;
  final VoidCallback on3DView;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final showSideActions = height >= 190;
        return ClipRect(
          child: ColoredBox(
            color: colors.surfaceContainerLow,
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: controller,
                  onPageChanged: onPageChanged,
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    final image = Padding(
                      padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 28.h),
                      child: AppNetworkImage(
                        url: images[index],
                        fit: BoxFit.contain,
                      ),
                    );
                    return index == 0
                        ? Hero(tag: 'product-image-${product.id}', child: image)
                        : image;
                  },
                ),
                if (product.hasDiscount)
                  Positioned(
                    top: 16.h,
                    left: 20.w,
                    child: DiscountBadge(
                      percentage: product.discountPercentage,
                    ),
                  ),
                if (showSideActions)
                  Positioned(
                    right: 16.w,
                    top: 0,
                    bottom: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SideAction(
                          icon: Icons.view_in_ar_outlined,
                          label: '3D View',
                          onTap: on3DView,
                        ),
                        SizedBox(height: 16.h),
                        _SideAction(
                          icon: Icons.zoom_in_rounded,
                          label: 'Zoom',
                          onTap: onZoom,
                        ),
                      ],
                    ),
                  ),
                if (images.length > 1)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 30.h,
                    child: _Dots(
                      count: images.length,
                      activeIndex: currentIndex,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SideAction extends StatelessWidget {
  const _SideAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.r,
            height: 56.r,
            decoration: BoxDecoration(
              color: colors.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12.r,
                  offset: Offset(0, 4.h),
                ),
              ],
            ),
            child: Icon(icon, size: 24.r, color: colors.onSurface),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: AppTypography.caption.copyWith(color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          width: active ? 9.r : 7.r,
          height: active ? 9.r : 7.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? AppColors.primary : colors.outline,
          ),
        );
      }),
    );
  }
}
