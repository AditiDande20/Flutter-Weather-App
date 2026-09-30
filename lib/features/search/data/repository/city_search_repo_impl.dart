import 'package:weather_app/features/search/domain/entities/search_entity.dart';

import '../../domain/repository/city_search_repository.dart';
import '../remote/city_search_remote.dart';

class CitySearchRepoImpl implements CitySearchRepository {
  CitySearchRemote citySearchRemote;

  CitySearchRepoImpl({required this.citySearchRemote});

  @override
  Future<List<SearchEntity>> searchCity(String cityName) {
    return citySearchRemote.searchCity(cityName);
  }
}
