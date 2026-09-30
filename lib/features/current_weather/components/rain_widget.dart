import 'dart:math';

import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_colors.dart';

class RainWidget extends StatefulWidget {
  const RainWidget({super.key});

  @override
  State<RainWidget> createState() => _RainBackgroundState();
}

class _RainBackgroundState extends State<RainWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: RainPainter(controller.value),
          size: Size.infinite,
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class RainPainter extends CustomPainter {
  final double animationValue;

  RainPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = AppColors.white.withValues(alpha: 0.4)
          ..strokeWidth = 1.2
          ..strokeCap = StrokeCap.round;

    final random = Random(1);

    for (int i = 0; i < 250; i++) {
      final x = random.nextDouble() * size.width;

      final startY =
          ((random.nextDouble() * size.height) + animationValue * size.height) %
          size.height;

      canvas.drawLine(Offset(x, startY), Offset(x - 3, startY + 15), paint);
    }
  }

  @override
  bool shouldRepaint(covariant RainPainter oldDelegate) => true;
}
