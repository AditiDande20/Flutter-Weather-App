import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/air_pollution/domain/repository/air_pollution_repository.dart';

import '../../domain/entities/air_pollution_entity.dart';
import '../states/air_pollution_forecast_states.dart';

class AirPollutionForecastCubit extends Cubit<AirPollutionForecastState> {
  AirPollutionRepository airPollutionRepository;

  AirPollutionForecastCubit({required this.airPollutionRepository})
    : super(AirPollutionForecastInitialState());

  Future<void> getAirPollutionForecastData() async {
    try {
      emit(AirPollutionForecastLoadingState());
      List<AirPollutionEntity> airPollutionEntityList =
          await airPollutionRepository.getAirPollutionForecastData();

      emit(
        AirPollutionForecastLoadedState(
          airPollutionEntityList: airPollutionEntityList,
        ),
      );
    } catch (error) {
      emit(AirPollutionForecastErrorState(message: error.toString()));
    }
  }
}
