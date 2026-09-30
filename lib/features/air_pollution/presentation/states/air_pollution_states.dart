import '../../domain/entities/air_pollution_entity.dart';

abstract class AirPollutionState {}

class AirPollutionInitialState extends AirPollutionState {}

class AirPollutionLoadingState extends AirPollutionState {}

class AirPollutionLoadedState extends AirPollutionState {
  List<AirPollutionEntity> airPollutionEntityList;
  AirPollutionLoadedState({required this.airPollutionEntityList});
}

class AirPollutionErrorState extends AirPollutionState {
  String message;
  AirPollutionErrorState({required this.message});
}
