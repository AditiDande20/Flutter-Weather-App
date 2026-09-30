import 'package:weather_app/features/current_weather/domain/entities/current_weather_entity.dart';
import 'package:weather_app/features/current_weather/domain/repository/current_weather_repository.dart';

import '../remote/current_weather_remote.dart';

class CurrentWeatherRepoImpl implements CurrentWeatherRepository {
  CurrentWeatherRemote currentWeatherRemote;
  CurrentWeatherRepoImpl({required this.currentWeatherRemote});

  @override
  Future<CurrentWeatherEntity> getCurrentWeatherData({
    double? lat,
    double? lon,
  }) async {
    return currentWeatherRemote.getCurrentWeatherData(lat: lat, lon: lon);
  }
}
