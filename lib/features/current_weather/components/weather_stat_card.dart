import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'glass_card.dart';

class WeatherStatCard extends StatelessWidget {
  final String title;
  final String icon;
  final String value;
  final String unit;
  final bool isClear;

  const WeatherStatCard({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.unit,
    required this.isClear,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      isClear: isClear,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 3),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(icon, height: 18, width: 18),
              SizedBox(width: 3),
              Row(
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 2, top: 5),
                    child: Text(
                      unit,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
