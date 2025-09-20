import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shadow_score/core/theming/color_manger.dart';

class FloatingParticlesWidget extends StatelessWidget {
  final Animation<double> particleAnimation;

  const FloatingParticlesWidget({super.key, required this.particleAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: particleAnimation,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: ParticlesPainter(particleAnimation.value),
        );
      },
    );
  }
}

class ParticlesPainter extends CustomPainter {
  final double animationValue;
  final List<Particle> particles = [];

  ParticlesPainter(this.animationValue) {
    _generateParticles();
  }

  void _generateParticles() {
    final random = math.Random(42);
    for (int i = 0; i < 50; i++) {
      particles.add(
        Particle(
          x: random.nextDouble(),
          y: random.nextDouble(),
          size: random.nextDouble() * 3 + 1,
          speed: random.nextDouble() * 0.5 + 0.2,
          color: i % 3 == 0
              ? ColorManager.orange
              : i % 3 == 1
              ? ColorManager.purple
              : ColorManager.white,
          opacity: random.nextDouble() * 0.6 + 0.2,
        ),
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final paint = Paint()
        ..color = particle.color.withOpacity(
          particle.opacity *
              (0.5 + 0.5 * math.sin(animationValue * 2 * math.pi)),
        )
        ..style = PaintingStyle.fill;

      final currentY =
          (particle.y + animationValue * particle.speed) % 1.2 - 0.1;
      final currentX =
          particle.x +
          0.1 * math.sin(animationValue * 2 * math.pi + particle.x * 10);

      canvas.drawCircle(
        Offset(currentX * size.width, currentY * size.height),
        particle.size.r,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class Particle {
  final double x;
  final double y;
  final double size;
  final double speed;
  final Color color;
  final double opacity;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
    required this.opacity,
  });
}
