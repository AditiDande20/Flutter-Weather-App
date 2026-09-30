import '../../domain/entities/air_pollution_entity.dart';

abstract class AirPollutionForecastState {}

class AirPollutionForecastInitialState extends AirPollutionForecastState {}

class AirPollutionForecastLoadingState extends AirPollutionForecastState {}

class AirPollutionForecastLoadedState extends AirPollutionForecastState {
  List<AirPollutionEntity> airPollutionEntityList;
  AirPollutionForecastLoadedState({required this.airPollutionEntityList});
}

class AirPollutionForecastErrorState extends AirPollutionForecastState {
  String message;
  AirPollutionForecastErrorState({required this.message});
}
