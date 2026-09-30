import 'package:flutter/material.dart';

import 'cloud_widget.dart';

class ClearSkyBackground extends StatelessWidget {
  const ClearSkyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        cloudWidget(
          imagePath: "assets/images/medium_cloud.png",
          duration: 90,
          top: 150,
          size: 250,
        ),
        cloudWidget(
          imagePath: "assets/images/small_cloud.png",
          duration: 50,
          top: 300,
          size: 120,
        ),
        cloudWidget(
          imagePath: "assets/images/big_cloud.png",
          duration: 70,
          top: 400,
          size: 90,
        ),
        cloudWidget(
          imagePath: "assets/images/medium_cloud.png",
          duration: 60,
          top: 450,
          size: 300,
        ),
      ],
    );
  }
}
