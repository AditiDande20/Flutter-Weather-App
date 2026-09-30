import 'package:dio/dio.dart';
import 'package:weather_app/core/network/api_service.dart';
import 'package:weather_app/features/search/data/model/search_model.dart';

import '../../domain/entities/search_entity.dart';

class CitySearchRemote {
  Dio dio;

  CitySearchRemote({required this.dio});

  Future<List<SearchEntity>> searchCity(String cityName) async {
    try {
      Map<String, dynamic> queryMap = {
        "q": cityName,
        "appid": ApiService.apiKey,
      };

      var response = await dio.get(
        ApiService.baseURL + ApiService.citySearchUrl,
        queryParameters: queryMap,
      );

      final List data = response.data;

      List<SearchModel> citySearchModelList =
          data.map((e) => SearchModel.fromJson(e)).toList();

      List<SearchEntity> searchEntityList =
          citySearchModelList.map((e) => e.toEntity()).toList();

      return searchEntityList;
    } catch (error) {
      throw Error();
    }
  }
}
