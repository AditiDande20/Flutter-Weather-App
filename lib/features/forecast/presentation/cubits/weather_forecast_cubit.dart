import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/forecast/domain/repository/weather_forecast_repository.dart';
import 'package:weather_app/features/forecast/presentation/cubits/weather_forecase_states.dart';

import '../../domain/entities/weather_forecast_entity.dart';

class WeatherForecastCubit extends Cubit<WeatherForecastState> {
  WeatherForecastRepository weatherForecastRepository;

  WeatherForecastCubit({required this.weatherForecastRepository})
    : super(WeatherForecastInitialState());

  Future<void> getWeatherForecastData({double? lat, double? lon}) async {
    try {
      emit(WeatherForecastLoadingState());
      List<WeatherForecastEntity> currentWeatherEntityList =
          await weatherForecastRepository.getWeatherForecastData(
            lat: lat,
            lon: lon,
          );
      emit(
        WeatherForecastLoadedState(
          weatherForecastEntityList: currentWeatherEntityList,
        ),
      );
    } catch (error) {
      emit(WeatherForecastErrorState(message: error.toString()));
    }
  }
}
