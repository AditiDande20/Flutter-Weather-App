import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class LightningWidget extends StatefulWidget {
  const LightningWidget({super.key});

  @override
  State<LightningWidget> createState() => _LightningWidgetState();
}

class _LightningWidgetState extends State<LightningWidget> {
  final random = Random();

  double opacity = 0;

  @override
  void initState() {
    super.initState();
    _startLightning();
  }

  void _startLightning() async {
    while (mounted) {
      // Random delay between strikes
      await Future.delayed(Duration(seconds: 5 + random.nextInt(10)));

      if (!mounted) return;

      // First flash
      setState(() => opacity = 0.4);

      await Future.delayed(const Duration(milliseconds: 100));

      setState(() => opacity = 0);

      // Sometimes do a second flash
      if (random.nextBool()) {
        await Future.delayed(const Duration(milliseconds: 120));

        setState(() => opacity = 0.7);

        await Future.delayed(const Duration(milliseconds: 80));

        setState(() => opacity = 0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 80),
        opacity: opacity,
        child: Container(color: AppColors.white),
      ),
    );
  }
}
