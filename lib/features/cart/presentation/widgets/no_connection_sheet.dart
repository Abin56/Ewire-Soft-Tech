import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/network/connectivity_provider.dart';

class NoConnectionSheet extends ConsumerStatefulWidget {
  const NoConnectionSheet({super.key});

  @override
  ConsumerState<NoConnectionSheet> createState() => _NoConnectionSheetState();
}

class _NoConnectionSheetState extends ConsumerState<NoConnectionSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat(reverse: true);

  bool _online = false;
  bool _checking = false;

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _handleReconnected() {
    if (_online) return;
    setState(() => _online = true);
    _pulse.stop();
    HapticFeedback.mediumImpact();
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) Navigator.of(context).pop(true);
    });
  }

  Future<void> _retry() async {
    if (_checking || _online) return;
    setState(() => _checking = true);
    final online = await checkOnline();
    if (!mounted) return;
    setState(() => _checking = false);
    if (online) _handleReconnected();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<bool>>(connectivityProvider, (_, next) {
      if (next.value == true) _handleReconnected();
    });

    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.xl,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colors.outline,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            SizedBox(height: AppSpacing.xl),
            _StatusBadge(online: _online, pulse: _pulse),
            SizedBox(height: AppSpacing.xl),
            Text(
              _online ? 'Back Online' : 'No Internet Connection',
              style: AppTypography.sectionTitle.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              _online
                  ? 'Completing your payment…'
                  : 'Turn on your Wi-Fi or mobile data to\ncomplete the payment.',
              textAlign: TextAlign.center,
              style: AppTypography.body.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            SizedBox(height: AppSpacing.xl),
            if (!_online) _WaitingChip(checking: _checking),
            SizedBox(height: AppSpacing.lg),
            if (!_online) ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _checking ? null : _retry,
                  child: _checking
                      ? SizedBox(
                          height: 20.r,
                          width: 20.r,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Try Again'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'Maybe later',
                  style: AppTypography.body.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.online, required this.pulse});

  final bool online;
  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    final accent = online ? AppColors.success : AppColors.discount;
    return SizedBox(
      width: 132.r,
      height: 132.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (!online)
            AnimatedBuilder(
              animation: pulse,
              builder: (context, _) => Container(
                width: (96 + 30 * pulse.value).r,
                height: (96 + 30 * pulse.value).r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.16 * (1 - pulse.value)),
                ),
              ),
            ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            width: 92.r,
            height: 92.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.14),
            ),
            child: Icon(
              online ? Icons.wifi_rounded : Icons.wifi_off_rounded,
              size: 44.r,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _WaitingChip extends StatelessWidget {
  const _WaitingChip({required this.checking});

  final bool checking;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 14.r,
            width: 14.r,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: colors.onSurfaceVariant,
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            checking ? 'Checking connection…' : 'Waiting for connection…',
            style: AppTypography.caption.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
