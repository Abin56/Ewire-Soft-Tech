import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../shared/widgets/app_button.dart';
import '../widgets/checkout_receipt_card.dart';
import '../widgets/success_badge.dart';

class CheckoutSuccessPage extends StatefulWidget {
  const CheckoutSuccessPage({super.key, required this.amount});

  final double amount;

  static bool soundEnabled = true;

  @override
  State<CheckoutSuccessPage> createState() => _CheckoutSuccessPageState();
}

class _CheckoutSuccessPageState extends State<CheckoutSuccessPage>
    with TickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat(reverse: true);

  late final Animation<double> _circle = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.0, 0.55, curve: Curves.elasticOut),
  );
  late final Animation<double> _ring = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.0, 0.70, curve: Curves.easeOut),
  );
  late final Animation<double> _check = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.40, 0.75, curve: Curves.easeOutBack),
  );
  late final Animation<double> _title = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.55, 0.82, curve: Curves.easeOut),
  );
  late final Animation<double> _details = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.70, 0.92, curve: Curves.easeOut),
  );
  late final Animation<double> _actions = CurvedAnimation(
    parent: _entrance,
    curve: const Interval(0.82, 1.0, curve: Curves.easeOut),
  );

  late final String _orderId;

  @override
  void initState() {
    super.initState();
    _orderId =
        'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}';
    _entrance.forward();
    HapticFeedback.mediumImpact();
    if (CheckoutSuccessPage.soundEnabled) _playChime();
  }

  void _playChime() => SystemSound.play(SystemSoundType.alert);

  @override
  void dispose() {
    _entrance.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Widget _fadeSlide(Animation<double> anim, Widget child) {
    return AnimatedBuilder(
      animation: anim,
      builder: (context, _) => Opacity(
        opacity: anim.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 18.h * (1 - anim.value)),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.xl,
                      AppSpacing.xl,
                      AppSpacing.lg,
                    ),
                    child: Column(
                      children: [
                        const Spacer(flex: 2),
                        SuccessBadge(
                          circle: _circle,
                          ring: _ring,
                          check: _check,
                          pulse: _pulse,
                        ),
                        SizedBox(height: AppSpacing.section),
                        _fadeSlide(
                          _title,
                          Text(
                            'Payment Successful!',
                            textAlign: TextAlign.center,
                            style: AppTypography.display.copyWith(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.w800,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.sm),
                        _fadeSlide(
                          _title,
                          Text(
                            'Your order has been placed and is being '
                            'processed. A confirmation is on its way.',
                            textAlign: TextAlign.center,
                            style: AppTypography.body.copyWith(
                              color: colors.onSurfaceVariant,
                              height: 1.5,
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.section),
                        _fadeSlide(
                          _details,
                          CheckoutReceiptCard(
                            amount: widget.amount,
                            orderId: _orderId,
                          ),
                        ),
                        const Spacer(flex: 3),
                        _fadeSlide(
                          _actions,
                          _Actions(
                            onContinue: () => context.goNamed(AppRoutes.home),
                            onViewOrder: () {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  const SnackBar(
                                    content: Text('Order tracking coming soon'),
                                  ),
                                );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.onContinue, required this.onViewOrder});

  final VoidCallback onContinue;
  final VoidCallback onViewOrder;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: AppButton(label: 'Continue Shopping', onPressed: onContinue),
        ),
        SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: onViewOrder,
          child: Text(
            'View Order Details',
            style: AppTypography.body.copyWith(
              color: AppColors.brand(Theme.of(context).brightness),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
