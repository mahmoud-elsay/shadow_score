import 'package:flutter/material.dart';
import 'package:shadow_score/core/routes/routes_name.dart';
import 'package:shadow_score/core/helpers/extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shadow_score/core/theming/color_manger.dart';
import 'package:shadow_score/featrues/splash/widgets/app_title_widget.dart';
import 'package:shadow_score/featrues/splash/widgets/glowing_orb_widget.dart';
import 'package:shadow_score/featrues/splash/widgets/lottie_animation_widget.dart';
import 'package:shadow_score/featrues/splash/widgets/floating_particles_widget.dart';
import 'package:shadow_score/featrues/splash/widgets/background_gradient_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _slideController;
  late AnimationController _particleController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _particleAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startAnimationSequence();
  }

  void _initAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    );

    _particleController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _particleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _particleController, curve: Curves.easeInOut),
    );
  }

  void _startAnimationSequence() async {
    _particleController.repeat();

    await Future.delayed(const Duration(milliseconds: 300));
    _fadeController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    _scaleController.forward();

    await Future.delayed(const Duration(milliseconds: 700));
    _slideController.forward();

    await Future.delayed(const Duration(milliseconds: 2800));
    _navigateToMatches();
  }

  void _navigateToMatches() {
    context.pushReplacementNamed(Routes.matchesScreen);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _slideController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            BackgroundGradientWidget(),
            FloatingParticlesWidget(particleAnimation: _particleAnimation),
            GlowingOrbWidget(fadeAnimation: _fadeAnimation),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LottieAnimationWidget(
                    scaleAnimation: _scaleAnimation,
                    fadeAnimation: _fadeAnimation,
                  ),
                  SizedBox(height: 40.h),
                  AppTitleWidget(
                    slideAnimation: _slideAnimation,
                    fadeAnimation: _fadeAnimation,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
