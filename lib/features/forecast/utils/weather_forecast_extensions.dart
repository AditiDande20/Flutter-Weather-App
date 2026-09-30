import 'dart:math';

import '../../../core/utility/date_time_helper.dart';
import '../domain/entities/weather_forecast_entity.dart';

extension WeatherForecastListX on List<WeatherForecastEntity> {
  List<String> get distinctDates =>
      map((e) => DateTimeHelper.formatChipDate(e.dateTime)).toSet().toList();

  double get globalMin => map((e) => e.minTemperature ?? 0).reduce(min);

  double get globalMax => map((e) => e.maxTemperature ?? 0).reduce(max);

  double get averageTemp =>
      map((e) => e.temperature ?? 0).reduce((a, b) => a + b) / length;
}
