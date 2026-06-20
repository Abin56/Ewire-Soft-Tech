import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({
    super.key,
    required this.rating,
    this.reviewCount = 0,
    this.iconSize = 16,
    this.style,
    this.compactReviews = false,
  });

  final double rating;
  final int reviewCount;
  final double iconSize;
  final TextStyle? style;
  final bool compactReviews;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final base = style ?? const TextStyle();
    final reviewLabel = compactReviews ? '$reviewCount' : '$reviewCount Reviews';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: iconSize.r, color: AppColors.rating),
        SizedBox(width: 4.w),
        Flexible(
          child: Text.rich(
            TextSpan(
              text: rating.toStringAsFixed(1),
              style: base.copyWith(fontWeight: FontWeight.w600),
              children: reviewCount > 0
                  ? [
                      TextSpan(
                        text: ' ($reviewLabel)',
                        style: base.copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ]
                  : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
