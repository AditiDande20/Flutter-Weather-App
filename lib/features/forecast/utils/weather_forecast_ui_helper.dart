import 'package:intl/intl.dart';

import '../../../core/utility/date_time_helper.dart';
import '../domain/entities/daily_forecast.dart';
import '../domain/entities/weather_forecast_entity.dart';

class WeatherForecastUiHelper {
  static WeatherForecastEntity getDominantForecast(
    List<WeatherForecastEntity> forecasts,
  ) {
    final Map<String, int> conditionCount = {};

    for (final forecast in forecasts) {
      final condition = forecast.weatherTitle ?? "Unknown";

      conditionCount.update(condition, (value) => value + 1, ifAbsent: () => 1);
    }

    final dominantCondition =
        conditionCount.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    return forecasts.firstWhere((e) => e.weatherTitle == dominantCondition);
  }

  static List<WeatherForecastEntity> getForecastByDates({
    required List<WeatherForecastEntity> forecasts,
    required DateTime dateTime,
  }) {
    return forecasts.where((forecast) {
      if (forecast.dateTime == null) return false;

      final date = DateTime.fromMillisecondsSinceEpoch(
        forecast.dateTime! * 1000,
      );

      return date.year == DateTime.now().year &&
          date.month == dateTime.month &&
          date.day == dateTime.day;
    }).toList();
  }

  static List<String> getTemperatureChipDates(
    List<WeatherForecastEntity> forecasts,
  ) {
    return forecasts
        .asMap()
        .entries
        .map((entry) {
          return DateTimeHelper.formatChipDate(entry.value.dateTime);
        })
        .toSet()
        .toList();
  }

  static bool isSameMonthAndDay(DateTime a, DateTime b) {
    return a.month == b.month && a.day == b.day;
  }

  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.month == tomorrow.month && date.day == tomorrow.day;
  }

  static List<DailyForecast> getDailyForecasts(
    List<WeatherForecastEntity> forecasts,
  ) {
    final Map<String, List<WeatherForecastEntity>> grouped = {};

    for (final forecast in forecasts) {
      final date = DateTime.fromMillisecondsSinceEpoch(
        (forecast.dateTime ?? 0) * 1000,
      );

      final key = "${date.year}-${date.month}-${date.day}";

      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(forecast);
    }

    return grouped.values.map((dayForecasts) {
      final first = dayForecasts.first;

      final date = DateTime.fromMillisecondsSinceEpoch(
        (first.dateTime ?? 0) * 1000,
      );

      final minTemp = dayForecasts
          .map((e) => e.minTemperature ?? 0)
          .reduce((a, b) => a < b ? a : b);

      final maxTemp = dayForecasts
          .map((e) => e.maxTemperature ?? 0)
          .reduce((a, b) => a > b ? a : b);

      // Highest rain chance of the day
      final rainProbability = dayForecasts
          .map((e) => (e.pop ?? 0) * 100)
          .reduce((a, b) => a > b ? a : b);

      return DailyForecast(
        day: DateFormat('EEE , d MMM').format(date),
        icon: first.weatherIcon ?? '',
        minTemp: minTemp,
        maxTemp: maxTemp,
        rainProbability: rainProbability,
        summary: getDailySummary(forecasts),
      );
    }).toList();
  }

  static String getDailySummary(List<WeatherForecastEntity> forecasts) {
    final rainCount =
        forecasts
            .where((e) => (e.weatherTitle ?? '').toLowerCase().contains('rain'))
            .length;

    if (rainCount >= 2) {
      return 'Rain Expected';
    }

    final cloudCount =
        forecasts
            .where(
              (e) => (e.weatherTitle ?? '').toLowerCase().contains('cloud'),
            )
            .length;

    if (cloudCount >= forecasts.length / 2) {
      return 'Mostly Cloudy';
    }

    return 'Mostly Sunny';
  }
}
