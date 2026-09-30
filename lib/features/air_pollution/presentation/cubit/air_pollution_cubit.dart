import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/air_pollution/domain/repository/air_pollution_repository.dart';
import 'package:weather_app/features/air_pollution/presentation/states/air_pollution_states.dart';

import '../../domain/entities/air_pollution_entity.dart';

class AirPollutionCubit extends Cubit<AirPollutionState> {
  AirPollutionRepository airPollutionRepository;

  AirPollutionCubit({required this.airPollutionRepository})
    : super(AirPollutionInitialState());

  Future<void> getCurrentAirPollution() async {
    try {
      emit(AirPollutionLoadingState());
      List<AirPollutionEntity> airPollutionEntityList =
          await airPollutionRepository.getCurrentAirPollution();

      emit(
        AirPollutionLoadedState(airPollutionEntityList: airPollutionEntityList),
      );
    } catch (error) {
      emit(AirPollutionErrorState(message: error.toString()));
    }
  }
}
