import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/theme/theme_cubit.dart';
import 'package:weather_app/core/theme/theme_state.dart';
import 'package:weather_app/core/utility/di.dart';
import 'package:weather_app/features/current_weather/presentation/cubits/current_weather_cubit.dart';
import 'package:weather_app/features/splash_screen.dart';

import 'core/theme/app_theme.dart';
import 'features/air_pollution/presentation/cubit/air_pollution_cubit.dart';
import 'features/air_pollution/presentation/cubit/air_pollution_forecast_cubit.dart';
import 'features/forecast/presentation/cubits/weather_forecast_cubit.dart';
import 'features/search/presentation/cubits/city_search_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di<CurrentWeatherCubit>()),
        BlocProvider(create: (_) => di<WeatherForecastCubit>()),
        BlocProvider(create: (_) => di<CitySearchCubit>()),
        BlocProvider(create: (_) => di<AirPollutionCubit>()),
        BlocProvider(create: (_) => di<AirPollutionForecastCubit>()),
        BlocProvider(create: (_) => di<ThemeCubit>()..loadTheme()),
      ],
      child: BlocBuilder<ThemeCubit, AppThemeMode>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: AppTheme.lightTheme,

            darkTheme: AppTheme.darkTheme,

            themeMode:
                state == AppThemeMode.dark ? ThemeMode.dark : ThemeMode.light,

            home: SplashScreen(),
          );
        },
      ),
    );
  }
}
