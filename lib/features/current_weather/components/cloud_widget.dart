import 'package:flutter/material.dart';

import 'moving_clouds_widget.dart';

Widget cloudWidget({
  required String imagePath,
  required int duration,
  required double top,
  required double size,
}) {
  return MovingCloudWidget(
    imagePath: imagePath,
    duration: duration,
    top: top,
    size: size,
  );
}
