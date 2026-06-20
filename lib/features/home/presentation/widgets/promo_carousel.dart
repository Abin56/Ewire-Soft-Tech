import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../data/home_models.dart';
import 'promo_banner.dart';

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({super.key, required this.promos, this.onTap});

  final List<HomePromo> promos;
  final VoidCallback? onTap;

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    if (widget.promos.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 4), (_) => _advance());
    }
  }

  void _advance() {
    if (!mounted || !_controller.hasClients) return;
    final next = (_index + 1) % widget.promos.length;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = 1.sw;
    final height = ((width - AppSpacing.page * 2) * 0.46).clamp(166.0.h, 196.0.h);

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.promos.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) =>
                PromoBanner(promo: widget.promos[i], onTap: widget.onTap),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _Dots(count: widget.promos.length, active: _index),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == active;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          width: isActive ? 18.w : 7.w,
          height: 7.h,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary
                : colors.onSurfaceVariant.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(4.r),
          ),
        );
      }),
    );
  }
}
