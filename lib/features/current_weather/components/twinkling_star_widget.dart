import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TwinklingStars extends StatefulWidget {
  const TwinklingStars({
    super.key,
    required this.width,
    required this.height,
    this.starCount = 500,
  });

  final double width;
  final double height;
  final int starCount;

  @override
  State<TwinklingStars> createState() => _TwinklingStarsState();
}

class _TwinklingStarsState extends State<TwinklingStars> {
  final List<StarData> stars = [];

  @override
  void initState() {
    super.initState();

    final random = Random();

    for (int i = 0; i < widget.starCount; i++) {
      stars.add(
        StarData(
          left: random.nextDouble() * widget.width,
          top: random.nextDouble() * widget.height,
          size: 1 + random.nextDouble() * 3,
          duration: Duration(milliseconds: 1000 + random.nextInt(4000)),
          maxOpacity: 0.4 + random.nextDouble() * 0.4,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children:
          stars.map((star) {
            return Positioned(
              left: star.left,
              top: star.top,
              child: Animate(
                effects: [
                  FadeEffect(
                    begin: 0.15,
                    end: star.maxOpacity,
                    duration: star.duration,
                  ),

                  ScaleEffect(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.3, 1.3),
                    duration: star.duration,
                  ),
                ],
                onPlay: (controller) => controller.repeat(reverse: true),

                child: Container(
                  width: star.size,
                  height: star.size,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCE6F2),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }
}

class StarData {
  final double left;
  final double top;
  final double size;
  final Duration duration;
  final double maxOpacity;

  StarData({
    required this.left,
    required this.top,
    required this.size,
    required this.duration,
    required this.maxOpacity,
  });
}
