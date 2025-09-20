import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shadow_score/core/theming/color_manger.dart';

class LottieAnimationWidget extends StatelessWidget {
  final Animation<double> scaleAnimation;
  final Animation<double> fadeAnimation;

  const LottieAnimationWidget({
    super.key,
    required this.scaleAnimation,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([scaleAnimation, fadeAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: scaleAnimation.value,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: Padding(
              padding: EdgeInsets.only(right: 40.w),
              child: Container(
                width: 240.w,
                height: 240.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: ColorManager.orange.withOpacity(0.4),
                      blurRadius: 35.r,
                      spreadRadius: 8.r,
                    ),
                    BoxShadow(
                      color: ColorManager.purple.withOpacity(0.3),
                      blurRadius: 50.r,
                      spreadRadius: 15.r,
                    ),
                  ],
                ),
                child: Lottie.asset(
                  'assets/lotties/Soccer_player_flying_kick_the_ball.json',
                  width: 240.w,
                  height: 240.h,
                  fit: BoxFit.cover,
                  repeat: true,
                  animate: true,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
