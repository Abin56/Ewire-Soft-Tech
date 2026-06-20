import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';

class ProductHighlightsRow extends StatelessWidget {
  const ProductHighlightsRow({super.key, required this.highlights});

  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < highlights.length; i++) ...[
          if (i > 0) SizedBox(width: 10.w),
          Flexible(child: _Highlight(label: highlights[i])),
        ],
      ],
    );
  }
}

class _Highlight extends StatelessWidget {
  const _Highlight({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(_iconFor(label), size: 18.r, color: AppColors.emerald),
        SizedBox(width: 6.w),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.caption.copyWith(color: colors.onSurface),
          ),
        ),
      ],
    );
  }

  IconData _iconFor(String label) {
    final l = label.toLowerCase();
    if (l.contains('battery')) return Icons.battery_charging_full_rounded;
    if (l.contains('sound') || l.contains('audio')) {
      return Icons.graphic_eq_rounded;
    }
    if (l.contains('noise') || l.contains('cancel')) {
      return Icons.noise_aware_rounded;
    }
    if (l.contains('display') || l.contains('retina') || l.contains('screen')) {
      return Icons.smartphone_rounded;
    }
    if (l.contains('water')) return Icons.water_drop_outlined;
    if (l.contains('usb') || l.contains('charg')) return Icons.usb_rounded;
    if (l.contains('crash') || l.contains('detect')) {
      return Icons.health_and_safety_outlined;
    }
    if (l.contains('spatial')) return Icons.spatial_audio_off_rounded;
    if (l.contains('leather') || l.contains('grain')) {
      return Icons.layers_outlined;
    }
    if (l.contains('zip')) return Icons.linear_scale_rounded;
    return Icons.verified_outlined;
  }
}
