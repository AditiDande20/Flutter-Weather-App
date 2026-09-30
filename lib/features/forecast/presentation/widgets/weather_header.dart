import 'package:flutter/material.dart';

class WeatherHeader extends StatelessWidget {
  final double avgTemp;
  final double low;
  final double high;
  final String avgWeatherIcon;
  final String avgWeatherTitle;

  const WeatherHeader({
    super.key,
    required this.low,
    required this.high,
    required this.avgTemp,
    required this.avgWeatherIcon,
    required this.avgWeatherTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's weather",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        SizedBox(height: 5),
        Row(
          children: [
            Text(
              "${avgTemp.round()}°",
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w300,
                height: 1,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.grey.withAlpha(38), blurRadius: 8),
                ],
              ),
              margin: const EdgeInsets.only(top: 4, left: 5),
              child: Image.network(
                "https://openweathermap.org/img/wn/$avgWeatherIcon@4x.png",
                width: 40,
                height: 40,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),

        Row(
          children: [
            Text(
              "Mostly ${avgWeatherTitle.toString()}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                height: 1,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            SizedBox(width: 10),
            Text(
              "${low.round()}°↓   ${high.round()}°↑",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
