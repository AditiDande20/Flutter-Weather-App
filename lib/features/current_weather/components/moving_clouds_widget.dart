import 'dart:math';

import 'package:flutter/material.dart';

class MovingCloudWidget extends StatefulWidget {
  final double top;
  final double size;
  final int duration;
  final double opacity;
  final String imagePath;

  const MovingCloudWidget({
    super.key,
    required this.top,
    required this.size,
    required this.duration,
    this.opacity = 0.5,
    required this.imagePath,
  });

  @override
  State<MovingCloudWidget> createState() => _MovingCloudState();
}

class _MovingCloudState extends State<MovingCloudWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  final random = Random();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.duration),
    );

    _controller.value = random.nextDouble();

    _controller.repeat();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return AnimatedBuilder(
      animation: _controller,
      child: Opacity(
        opacity: widget.opacity,
        child: Image.asset(
          widget.imagePath,
          width: widget.size,
          fit: BoxFit.contain,
        ),
      ),
      builder: (context, child) {
        final left =
            -widget.size + (screenWidth + widget.size * 2) * _controller.value;

        final top = widget.top + sin(_controller.value * pi * 2) * 8;

        return Positioned(left: left, top: top, child: child!);
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
