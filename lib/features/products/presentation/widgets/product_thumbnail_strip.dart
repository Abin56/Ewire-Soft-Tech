import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../shared/widgets/app_network_image.dart';

class ProductThumbnailStrip extends StatelessWidget {
  const ProductThumbnailStrip({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.onSelected,
    this.maxVisible = 5,
  });

  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final int maxVisible;

  static const double _size = 64;

  @override
  Widget build(BuildContext context) {
    final visibleCount = images.length > maxVisible
        ? maxVisible
        : images.length;
    final overflow = images.length - visibleCount;
    final itemCount = visibleCount + (overflow > 0 ? 1 : 0);

    return SizedBox(
      height: _size.r,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          if (index >= visibleCount) {
            return _OverflowTile(count: overflow);
          }
          return _Thumb(
            url: images[index],
            selected: index == selectedIndex,
            onTap: () => onSelected(index),
          );
        },
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({
    required this.url,
    required this.selected,
    required this.onTap,
  });

  final String url;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: ProductThumbnailStrip._size.r,
        height: ProductThumbnailStrip._size.r,
        padding: EdgeInsets.all(6.r),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected
                ? AppColors.brand(colors.brightness)
                : colors.outline,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: AppNetworkImage(
          url: url,
          fit: BoxFit.contain,
          borderRadius: AppRadius.sm,
        ),
      ),
    );
  }
}

class _OverflowTile extends StatelessWidget {
  const _OverflowTile({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: ProductThumbnailStrip._size.r,
      height: ProductThumbnailStrip._size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Text(
        '+$count',
        style: AppTypography.cardTitle.copyWith(
          color: AppColors.brand(colors.brightness),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
