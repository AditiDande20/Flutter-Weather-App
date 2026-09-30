import '../../domain/entities/weather_forecast_entity.dart';

abstract class WeatherForecastState {}

class WeatherForecastInitialState extends WeatherForecastState {}

class WeatherForecastLoadingState extends WeatherForecastState {}

class WeatherForecastLoadedState extends WeatherForecastState {
  List<WeatherForecastEntity> weatherForecastEntityList;
  WeatherForecastLoadedState({required this.weatherForecastEntityList});
}

class WeatherForecastErrorState extends WeatherForecastState {
  String message;
  WeatherForecastErrorState({required this.message});
}
