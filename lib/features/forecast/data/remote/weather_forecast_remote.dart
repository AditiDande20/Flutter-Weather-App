import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/core/network/api_service.dart';
import 'package:weather_app/core/utility/geoloactor_service.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';

import '../model/weather_forecast_model.dart';

class WeatherForecastRemote {
  Dio dio;

  WeatherForecastRemote({required this.dio});

  Future<List<WeatherForecastEntity>> getWeatherForecastData({
    double? lat,
    double? lon,
  }) async {
    try {
      Position position = await getLocation();

      Map<String, dynamic> queryMap = {
        "lat": lat ?? position.latitude,
        "lon": lon ?? position.longitude,
        "appid": ApiService.apiKey,
        "units": "metric",
      };

      var response = await dio.get(
        ApiService.baseURL + ApiService.weatherForecastUrl,
        queryParameters: queryMap,
      );

      List<WeatherForecastEntity> weatherForecastEntityList =
          WeatherForecastModel.fromJson(response.data).toEntityList();
      return weatherForecastEntityList;
    } catch (error) {
      throw Error();
    }
  }
}
