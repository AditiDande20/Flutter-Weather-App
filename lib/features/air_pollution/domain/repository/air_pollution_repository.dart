import 'package:weather_app/features/air_pollution/domain/entities/air_pollution_entity.dart';

abstract class AirPollutionRepository {
  Future<List<AirPollutionEntity>> getCurrentAirPollution();
  Future<List<AirPollutionEntity>> getAirPollutionForecastData();
}
