import 'package:flutter/material.dart';

import '../domain/entities/daily_forecast.dart';

class RainProbabilityTile extends StatelessWidget {
  final DailyForecast forecast;

  const RainProbabilityTile({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              forecast.day,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8),
              ],
            ),
            child: Image.network(
              "https://openweathermap.org/img/wn/${forecast.icon}@2x.png",
              width: 30,
              height: 30,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: forecast.rainProbability / 100,
                minHeight: 5,
                backgroundColor: Colors.grey.shade300,
                valueColor: const AlwaysStoppedAnimation(Colors.deepPurple),
              ),
            ),
          ),

          const SizedBox(width: 12),

          SizedBox(
            width: 40,
            child: Text(
              "${forecast.rainProbability.round()}%",
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
