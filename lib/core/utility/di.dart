import 'package:get_it/get_it.dart';
import 'package:weather_app/core/network/api_service.dart';
import 'package:weather_app/features/current_weather/data/repository/current_weather_repo_impl.dart';
import 'package:weather_app/features/current_weather/domain/repository/current_weather_repository.dart';
import 'package:weather_app/features/current_weather/presentation/cubits/current_weather_cubit.dart';

import '../../features/air_pollution/data/remote/air_pollution_remote.dart';
import '../../features/air_pollution/data/repository/air_pollution_repo_impl.dart';
import '../../features/air_pollution/domain/repository/air_pollution_repository.dart';
import '../../features/air_pollution/presentation/cubit/air_pollution_cubit.dart';
import '../../features/air_pollution/presentation/cubit/air_pollution_forecast_cubit.dart';
import '../../features/current_weather/data/remote/current_weather_remote.dart';
import '../../features/forecast/data/remote/weather_forecast_remote.dart';
import '../../features/forecast/data/repository/weather_forecast_repo_impl.dart';
import '../../features/forecast/domain/repository/weather_forecast_repository.dart';
import '../../features/forecast/presentation/cubits/weather_forecast_cubit.dart';
import '../../features/search/data/remote/city_search_remote.dart';
import '../../features/search/data/repository/city_search_repo_impl.dart';
import '../../features/search/domain/repository/city_search_repository.dart';
import '../../features/search/presentation/cubits/city_search_cubit.dart';
import '../theme/theme_cubit.dart';

final di = GetIt.instance;

Future<void> setup() async {
  // Register remote data sources
  di.registerLazySingleton(
    () => CurrentWeatherRemote(dio: ApiService.getDio()),
  );
  di.registerLazySingleton(
    () => WeatherForecastRemote(dio: ApiService.getDio()),
  );
  di.registerLazySingleton(() => CitySearchRemote(dio: ApiService.getDio()));
  di.registerLazySingleton(() => AirPollutionRemote(dio: ApiService.getDio()));

  // Register Repositories
  di.registerLazySingleton<CurrentWeatherRepository>(
    () => CurrentWeatherRepoImpl(currentWeatherRemote: di()),
  );
  di.registerLazySingleton<WeatherForecastRepository>(
    () => WeatherForecastRepoImpl(weatherForecastRemote: di()),
  );
  di.registerLazySingleton<CitySearchRepository>(
    () => CitySearchRepoImpl(citySearchRemote: di()),
  );
  di.registerLazySingleton<AirPollutionRepository>(
    () => AirPollutionRepoImpl(airPollutionRemote: di()),
  );

  // Register Blocs (Use registerFactory so a new instance is created when needed)
  di.registerFactory(() => CurrentWeatherCubit(currentWeatherRepository: di()));
  di.registerFactory(
    () => WeatherForecastCubit(weatherForecastRepository: di()),
  );
  di.registerFactory(() => ThemeCubit());
  di.registerFactory(() => CitySearchCubit(citySearchRepository: di()));
  di.registerFactory(() => AirPollutionCubit(airPollutionRepository: di()));
  di.registerFactory(
    () => AirPollutionForecastCubit(airPollutionRepository: di()),
  );
}
