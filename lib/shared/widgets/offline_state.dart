import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';

class OfflineState extends StatefulWidget {
  const OfflineState({
    super.key,
    required this.onRetry,
    this.onShowSaved,
    this.savedCount,
    this.message = 'You’re not connected to the internet.\nCheck your '
        'connection and try again.',
  });

  final VoidCallback onRetry;
  final VoidCallback? onShowSaved;
  final int? savedCount;
  final String message;

  @override
  State<OfflineState> createState() => _OfflineStateState();
}

class _OfflineStateState extends State<OfflineState>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final accent = AppColors.brand(colors.brightness);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: 12.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 156.r,
            height: 156.r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _pulse,
                  builder: (context, _) => Container(
                    width: (104 + 44 * _pulse.value).r,
                    height: (104 + 44 * _pulse.value).r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: 0.10 * (1 - _pulse.value)),
                    ),
                  ),
                ),
                Container(
                  width: 100.r,
                  height: 100.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    Icons.wifi_off_rounded,
                    size: 46.r,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            'You’re Offline',
            style: AppTypography.sectionTitle.copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            widget.message,
            textAlign: TextAlign.center,
            style: AppTypography.body.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: widget.onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 20),
              label: const Text('Try Again'),
            ),
          ),
          if (widget.onShowSaved != null) ...[
            SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: widget.onShowSaved,
                icon: const Icon(Icons.inventory_2_outlined, size: 20),
                label: Text(
                  widget.savedCount != null
                      ? 'Show Saved Products (${widget.savedCount})'
                      : 'Show Saved Products',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
