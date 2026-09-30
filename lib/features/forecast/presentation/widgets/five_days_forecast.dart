import 'package:flutter/material.dart';

import '../../components/forecast_tile.dart';
import '../../domain/entities/daily_forecast.dart';
import '../../domain/entities/weather_forecast_entity.dart';

class FiveDaysForecast extends StatelessWidget {
  final List<DailyForecast> dailyForecasts;
  final List<WeatherForecastEntity> weatherForecastEntityList;
  final double low;
  final double high;

  const FiveDaysForecast({
    super.key,
    required this.dailyForecasts,
    required this.weatherForecastEntityList,
    required this.low,
    required this.high,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30, bottom: 20, left: 10, right: 10),
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.online_prediction,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                "5 days forecast",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 5),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dailyForecasts.length,
            itemBuilder: (context, index) {
              return ForecastTile(
                forecast: dailyForecasts[index],
                globalMin: low,
                globalMax: high,
                weatherForecastEntity: weatherForecastEntityList[index],
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Divider(
                indent: 30,
                endIndent: 30,
                height: 0.5,
                color: Theme.of(context).colorScheme.secondary.withAlpha(50),
              );
            },
          ),
        ],
      ),
    );
  }
}
