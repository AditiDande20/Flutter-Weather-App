import '../entities/weather_forecast_entity.dart';

abstract class WeatherForecastRepository {
  Future<List<WeatherForecastEntity>> getWeatherForecastData({
    double? lat,
    double? lon,
  });
}
