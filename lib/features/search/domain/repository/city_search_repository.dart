import 'package:weather_app/features/search/domain/entities/search_entity.dart';

abstract class CitySearchRepository {
  Future<List<SearchEntity>> searchCity(String cityName);
}
