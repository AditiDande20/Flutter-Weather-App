import 'dart:math';

import 'package:flutter/material.dart';
import 'package:weather_app/core/utility/date_time_helper.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';
import 'package:fl_chart/fl_chart.dart';

class TemperatureChart extends StatelessWidget {
  final List<WeatherForecastEntity> forecasts;
  final double minY;
  final double maxY;

  const TemperatureChart({
    super.key,
    required this.forecasts,
    required this.minY,
    required this.maxY,
  });

  List<FlSpot> getTempSpots(List<WeatherForecastEntity> forecasts) {
    return forecasts.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.temperature ?? 0);
    }).toList();
  }

  List<FlSpot> getMinTempSpots(List<WeatherForecastEntity> forecasts) {
    return forecasts.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.minTemperature ?? 0);
    }).toList();
  }

  List<FlSpot> getMaxTempSpots(List<WeatherForecastEntity> forecasts) {
    return forecasts.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.maxTemperature ?? 0);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          width: max(MediaQuery.of(context).size.width, forecasts.length * 80),
          child: LineChart(
            LineChartData(
              minX: -0.5,
              maxX: forecasts.length - 0.5,
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (touchedSpot) {
                    return Colors.deepPurple;
                  },
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      return LineTooltipItem(
                        "${spot.y.round()}°",
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),

              minY: minY,
              maxY: maxY + 2,

              gridData: FlGridData(show: true, drawVerticalLine: false),

              borderData: FlBorderData(show: false),

              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),

                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    interval: 5,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        "${value.toInt()}°",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 12,
                        ),
                      );
                    },
                  ),
                ),

                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      // Only show integer positions
                      if (value != value.roundToDouble()) {
                        return const SizedBox();
                      }

                      final index = value.toInt();

                      if (index < 0 || index >= forecasts.length) {
                        return const SizedBox();
                      }

                      return SideTitleWidget(
                        meta: meta,
                        space: 10,
                        child: Text(
                          DateTimeHelper.getHour(forecasts[index].dateTime),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: 11,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              lineBarsData: [
                //buildLine(getMaxTempSpots(forecasts), Colors.red),
                buildLine(getTempSpots(forecasts), Colors.deepPurple),

                //buildLine(getMinTempSpots(forecasts), Colors.green),
              ],
            ),
          ),
        ),
      ),
    );
  }

  LineChartBarData buildLine(List<FlSpot> spots, Color color) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: color,
      barWidth: 3,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        color: Colors.deepPurple.withValues(alpha: 0.15),
      ),
    );
  }
}
