import 'package:flutter/material.dart';

import 'cloud_widget.dart';

class CloudySkyBackground extends StatelessWidget {
  final bool isNight;

  const CloudySkyBackground({super.key, required this.isNight});

  @override
  Widget build(BuildContext context) {
    final cloudAsset =
        isNight
            ? "assets/images/heavy_cloud_grey.png"
            : "assets/images/heavy_cloud_white.png";

    return Stack(
      children: [
        cloudWidget(imagePath: cloudAsset, duration: 45, top: 150, size: 700),
        cloudWidget(imagePath: cloudAsset, duration: 50, top: 250, size: 300),
        cloudWidget(imagePath: cloudAsset, duration: 35, top: 350, size: 450),
        cloudWidget(imagePath: cloudAsset, duration: 60, top: 400, size: 600),
        cloudWidget(imagePath: cloudAsset, duration: 40, top: 500, size: 500),
      ],
    );
  }
}
