import 'package:flutter/material.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';

import '../../../../core/utility/date_time_helper.dart';

class HourlyForecast extends StatelessWidget {
  final List<WeatherForecastEntity> todaysForecastList;

  const HourlyForecast({super.key, required this.todaysForecastList});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20, bottom: 30),
      width: MediaQuery.of(context).size.width,
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: todaysForecastList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final forecast = todaysForecastList[index];

          return Card(
            elevation: 2,
            color: Theme.of(context).cardColor,
            child: SizedBox(
              width: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(DateTimeHelper.getHour(forecast.dateTime)),

                  const SizedBox(height: 5),

                  Image.network(
                    "https://openweathermap.org/img/wn/${forecast.weatherIcon}@2x.png",
                    width: 40,
                    height: 40,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${forecast.minTemperature?.round()}°",
                        style: TextStyle(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          "${forecast.temperature?.round()}°",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      Text(
                        "${forecast.maxTemperature?.round()}°",
                        style: TextStyle(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
