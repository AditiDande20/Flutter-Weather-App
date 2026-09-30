import '../entities/current_weather_entity.dart';

abstract class CurrentWeatherRepository {
  Future<CurrentWeatherEntity> getCurrentWeatherData({
    double? lat,
    double? lon,
  });
}
