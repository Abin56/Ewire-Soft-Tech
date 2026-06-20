import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (isLoading) {
      child = SizedBox(
        height: 20.r,
        width: 20.r,
        child: const CircularProgressIndicator(strokeWidth: 2),
      );
    } else {
      final label = Flexible(
        child: Text(
          this.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
        ),
      );
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: icon != null
            ? [Icon(icon, size: 20.r), SizedBox(width: 8.w), label]
            : [label],
      );
    }

    return FilledButton(onPressed: isLoading ? null : onPressed, child: child);
  }
}
