import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';

import '../domain/entities/daily_forecast.dart';

class ForecastTile extends StatelessWidget {
  final DailyForecast forecast;
  final WeatherForecastEntity weatherForecastEntity;
  final double globalMin;
  final double globalMax;

  const ForecastTile({
    super.key,
    required this.forecast,
    required this.globalMin,
    required this.globalMax,
    required this.weatherForecastEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.all(0),
        childrenPadding: EdgeInsets.all(0),
        minTileHeight: 30,
        title: Row(
          children: [
            SizedBox(
              width: 83,
              child: Text(
                forecast.day,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),

            const SizedBox(width: 10),

            SizedBox(
              width: 35,
              child: Text(
                "${forecast.minTemp.round()}°↓",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(width: 5),

            SizedBox(
              width: 35,
              child: Text(
                "${forecast.maxTemp.round()}°↑",
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(width: 20),

            Text(
              forecast.summary,
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 13),
            ),

            const SizedBox(width: 10),

            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Image.network(
                "https://openweathermap.org/img/wn/${forecast.icon}@2x.png",
                width: 30,
              ),
            ),
          ],
        ),
        children: [
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            childAspectRatio: 2.5,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
            children: [
              expandableDetailRow(
                context: context,
                title: "Wind speed",
                value: weatherForecastEntity.windSpeed.toString(),
                icon: "assets/icons/wind.svg",
                unit: "km/h",
              ),
              expandableDetailRow(
                context: context,
                title: "Wind degree",
                value: "${weatherForecastEntity.windDegree}°",
                icon: "assets/icons/wind.svg",
                unit: "",
              ),
              expandableDetailRow(
                context: context,
                title: "Rain probability",
                value: "${forecast.rainProbability.round()}",
                icon: "assets/icons/rain.svg",
                unit: "%",
              ),
              expandableDetailRow(
                context: context,
                title: "Pressure",
                value: "${weatherForecastEntity.pressure}",
                icon: "assets/icons/pressure.svg",
                unit: "mbar",
              ),
              expandableDetailRow(
                context: context,
                title: "Humidity",
                value: "${weatherForecastEntity.humidity}",
                icon: "assets/icons/humidity.svg",
                unit: "%",
              ),
              expandableDetailRow(
                context: context,
                title: "Visibility",
                value: "${weatherForecastEntity.visibility}",
                icon: "assets/icons/visibility.svg",
                unit: " km",
              ),
              expandableDetailRow(
                context: context,
                title: "Sea level",
                value: "${weatherForecastEntity.seaLevel}",
                icon: "assets/icons/sea.svg",
                unit: " mbar",
              ),
              expandableDetailRow(
                context: context,
                title: "Ground level",
                value: "${weatherForecastEntity.groundLevel}°",
                icon: "assets/icons/sea.svg",
                unit: " mbar",
              ),
              expandableDetailRow(
                context: context,
                title: "Real feel",
                value:
                    "${weatherForecastEntity.feelsLikeTemperature?.round()}°",
                icon: "assets/icons/temperature.svg",
                unit: "",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget expandableDetailRow({
    required BuildContext context,
    required String icon,
    required String title,
    required String value,
    required String unit,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  icon,
                  height: 10,
                  width: 10,
                  color: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(width: 3),
                Text(
                  title,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 3),
                Text(
                  unit,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
