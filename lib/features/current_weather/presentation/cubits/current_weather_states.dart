import 'package:weather_app/features/current_weather/domain/entities/current_weather_entity.dart';

abstract class CurrentWeatherState {}

class CurrentWeatherInitialState extends CurrentWeatherState {}

class CurrentWeatherLoadingState extends CurrentWeatherState {}

class CurrentWeatherLoadedState extends CurrentWeatherState {
  CurrentWeatherEntity currentWeatherEntity;
  CurrentWeatherLoadedState({required this.currentWeatherEntity});
}

class CurrentWeatherErrorState extends CurrentWeatherState {
  String message;
  CurrentWeatherErrorState({required this.message});
}
