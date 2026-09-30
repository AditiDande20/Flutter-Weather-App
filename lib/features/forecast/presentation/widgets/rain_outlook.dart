import 'package:flutter/material.dart';

import '../../components/rain_probability_item.dart';
import '../../domain/entities/daily_forecast.dart';

class RainOutlook extends StatelessWidget {
  final List<DailyForecast> dailyForecasts;
  const RainOutlook({super.key, required this.dailyForecasts});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 10, right: 10, bottom: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.water_drop_outlined,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                "Rain Outlook",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 5),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dailyForecasts.length,
            itemBuilder: (context, index) {
              return RainProbabilityTile(forecast: dailyForecasts[index]);
            },
          ),
        ],
      ),
    );
  }
}
