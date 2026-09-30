import 'package:weather_app/features/current_weather/domain/entities/current_weather_entity.dart';
import 'package:weather_app/features/current_weather/domain/repository/current_weather_repository.dart';

import 'current_weather_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CurrentWeatherCubit extends Cubit<CurrentWeatherState> {
  CurrentWeatherRepository currentWeatherRepository;

  CurrentWeatherCubit({required this.currentWeatherRepository})
    : super(CurrentWeatherInitialState());

  Future<void> getCurrentWeatherData({double? lat, double? lon}) async {
    try {
      emit(CurrentWeatherLoadingState());
      CurrentWeatherEntity currentWeatherEntity = await currentWeatherRepository
          .getCurrentWeatherData(lat: lat, lon: lon);
      emit(
        CurrentWeatherLoadedState(currentWeatherEntity: currentWeatherEntity),
      );
    } catch (error) {
      emit(CurrentWeatherErrorState(message: error.toString()));
    }
  }
}
