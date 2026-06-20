import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({
    super.key,
    this.size = 20,
    this.withBackground = true,
    this.initial = false,
  });

  final double size;

  final bool withBackground;
  final bool initial;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _active = widget.initial;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final icon = AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, anim) =>
          ScaleTransition(scale: anim, child: child),
      child: Icon(
        _active ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        key: ValueKey(_active),
        size: widget.size.r,
        color: _active ? AppColors.discount : colors.onSurfaceVariant,
      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _active = !_active),
      child: widget.withBackground
          ? Container(
              padding: EdgeInsets.all(7.r),
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.92),
                shape: BoxShape.circle,
              ),
              child: icon,
            )
          : Padding(padding: EdgeInsets.all(6.r), child: icon),
    );
  }
}
