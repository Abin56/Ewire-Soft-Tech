import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../app/theme/app_colors.dart';
import '../splash_constants.dart';

class SplashLogoAnimation extends StatefulWidget {
  const SplashLogoAnimation({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<SplashLogoAnimation> createState() => _SplashLogoAnimationState();
}

class _SplashLogoAnimationState extends State<SplashLogoAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: SplashConstants.animationDuration,
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: SplashConstants.fadeInterval,
    );
    _scale = Tween<double>(begin: SplashConstants.scaleBegin, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: SplashConstants.growInterval),
    );
    _slide = Tween<Offset>(begin: SplashConstants.slideBegin, end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: SplashConstants.growInterval,
          ),
        );

    _controller
      ..addStatusListener(_handleStatus)
      ..forward();
  }

  Future<void> _handleStatus(AnimationStatus status) async {
    if (status != AnimationStatus.completed) return;
    await Future<void>.delayed(SplashConstants.holdBeforeExit);
    if (mounted) widget.onCompleted?.call();
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: SlideTransition(
          position: _slide,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const _LogoMark(),
              SizedBox(height: 28.h),
              _Wordmark(),
              SizedBox(height: 12.h),
              Text(
                SplashConstants.tagline,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SplashConstants.logoSize,
      height: SplashConstants.logoSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: SplashConstants.logoSize,
            color: Colors.white,
          ),
          Align(
            alignment: const Alignment(0, 0.32),
            child: Text(
              'S',
              style: GoogleFonts.inter(
                fontSize: 30.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.emerald,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final base = GoogleFonts.inter(
      fontSize: 40.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    );
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: SplashConstants.appNamePrefix,
            style: base.copyWith(color: Colors.white),
          ),
          TextSpan(
            text: SplashConstants.appNameSuffix,
            style: base.copyWith(color: AppColors.emerald),
          ),
        ],
      ),
    );
  }
}
