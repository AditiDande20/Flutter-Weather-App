import 'package:weather_app/features/air_pollution/data/remote/air_pollution_remote.dart';
import 'package:weather_app/features/air_pollution/domain/entities/air_pollution_entity.dart';
import 'package:weather_app/features/air_pollution/domain/repository/air_pollution_repository.dart';

class AirPollutionRepoImpl implements AirPollutionRepository {
  AirPollutionRemote airPollutionRemote;

  AirPollutionRepoImpl({required this.airPollutionRemote});

  @override
  Future<List<AirPollutionEntity>> getCurrentAirPollution() {
    return airPollutionRemote.getCurrentAirPollutionData();
  }

  @override
  Future<List<AirPollutionEntity>> getAirPollutionForecastData() {
    return airPollutionRemote.getAirPollutionForecastData();
  }
}
