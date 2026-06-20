import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({
    super.key,
    required this.count,
    required this.onTap,
    this.icon = Icons.shopping_cart_outlined,
    this.iconSize = 25,
    this.color,
  });

  final int count;
  final VoidCallback onTap;
  final IconData icon;
  final double iconSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return InkResponse(
      onTap: onTap,
      radius: 26.r,
      child: SizedBox(
        width: 44.r,
        height: 44.r,
        child: Center(
          child: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            backgroundColor: AppColors.emerald,
            textColor: Colors.white,
            child: Icon(
              icon,
              size: iconSize.r,
              color: color ?? onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
