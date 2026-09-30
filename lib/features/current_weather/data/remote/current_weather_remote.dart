import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/core/network/api_service.dart';
import 'package:weather_app/core/utility/geoloactor_service.dart';
import 'package:weather_app/features/current_weather/data/model/current_weather_model.dart';

import '../../domain/entities/current_weather_entity.dart';

class CurrentWeatherRemote {
  Dio dio;

  CurrentWeatherRemote({required this.dio});

  Future<CurrentWeatherEntity> getCurrentWeatherData({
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
        ApiService.baseURL + ApiService.currentWeatherUrl,
        queryParameters: queryMap,
      );

      CurrentWeatherEntity currentWeatherEntity =
          CurrentWeatherModel.fromJson(response.data).toEntity();
      return currentWeatherEntity;
    } catch (error) {
      throw Error();
    }
  }
}
