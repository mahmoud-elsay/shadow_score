import 'package:flutter/material.dart';
import 'package:shadow_score/core/theming/color_manger.dart';

class BackgroundGradientWidget extends StatelessWidget {
  const BackgroundGradientWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.2,
          colors: [
            ColorManager.darkBlack.withOpacity(0.8),
            ColorManager.darkGrey.withOpacity(0.4),
            ColorManager.black,
            ColorManager.black,
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              ColorManager.green.withOpacity(0.05),
              Colors.transparent,
              ColorManager.blue.withOpacity(0.03),
              Colors.transparent,
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
          ),
        ),
      ),
    );
  }
}
