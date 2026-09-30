import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/core/network/api_service.dart';
import 'package:weather_app/core/utility/geoloactor_service.dart';
import 'package:weather_app/features/air_pollution/domain/entities/air_pollution_entity.dart';

import '../model/air_pollution_model.dart';

class AirPollutionRemote {
  Dio dio;

  AirPollutionRemote({required this.dio});

  Future<List<AirPollutionEntity>> getCurrentAirPollutionData() async {
    try {
      Position position = await getLocation();

      Map<String, dynamic> queryMap = {
        "lat": position.latitude,
        "lon": position.longitude,
        "appid": ApiService.apiKey,
      };

      var response = await dio.get(
        ApiService.baseURL + ApiService.currentAirPollutionUrl,
        queryParameters: queryMap,
      );

      print(
        "api ::: ${ApiService.baseURL + ApiService.currentAirPollutionUrl}",
      );
      print("queryMap ::: $queryMap");
      print("response ::: $response");

      List<AirPollutionEntity> airPollutionEntityList =
          AirPollutionModel.fromJson(response.data).toEntityList();
      return airPollutionEntityList;
    } catch (error) {
      throw Error();
    }
  }

  Future<List<AirPollutionEntity>> getAirPollutionForecastData() async {
    try {
      Position position = await getLocation();

      Map<String, dynamic> queryMap = {
        "lat": position.latitude,
        "lon": position.longitude,
        "appid": ApiService.apiKey,
      };

      var response = await dio.get(
        ApiService.baseURL + ApiService.airPollutionForecastUrl,
        queryParameters: queryMap,
      );

      List<AirPollutionEntity> airPollutionEntityList =
          AirPollutionModel.fromJson(response.data).toEntityList();
      return airPollutionEntityList;
    } catch (error) {
      rethrow;
    }
  }
}
