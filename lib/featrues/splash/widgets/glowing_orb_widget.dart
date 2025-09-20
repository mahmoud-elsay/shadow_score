import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shadow_score/core/theming/color_manger.dart';

class GlowingOrbWidget extends StatelessWidget {
  final Animation<double> fadeAnimation;

  const GlowingOrbWidget({
    super.key,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: fadeAnimation,
      builder: (context, child) {
        return Positioned(
          top: 100.h,
          right: 50.w,
          child: Transform.rotate(
            angle: fadeAnimation.value * 2 * math.pi,
            child: Opacity(
              opacity: fadeAnimation.value * 0.6,
              child: Container(
                width: 80.w,
                height: 80.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorManager.orange.withOpacity(0.8),
                      ColorManager.orange.withOpacity(0.2),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.7, 1.0],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}