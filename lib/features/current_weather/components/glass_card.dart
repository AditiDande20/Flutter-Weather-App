import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final bool isClear;

  const GlassCard({super.key, required this.child, required this.isClear});

  @override
  Widget build(BuildContext context) {
    print("isClear ::: $isClear");
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color:
                isClear == true
                    ? AppColors.white.withValues(alpha: 0.15)
                    : AppColors.black.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(15),
          ),
          child: child,
        ),
      ),
    );
  }
}
