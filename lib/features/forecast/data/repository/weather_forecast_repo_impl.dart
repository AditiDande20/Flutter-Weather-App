import 'package:weather_app/features/forecast/data/remote/weather_forecast_remote.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';
import 'package:weather_app/features/forecast/domain/repository/weather_forecast_repository.dart';

class WeatherForecastRepoImpl implements WeatherForecastRepository {
  WeatherForecastRemote weatherForecastRemote;

  WeatherForecastRepoImpl({required this.weatherForecastRemote});

  @override
  Future<List<WeatherForecastEntity>> getWeatherForecastData({
    double? lat,
    double? lon,
  }) async {
    return weatherForecastRemote.getWeatherForecastData(lat: lat, lon: lon);
  }
}
