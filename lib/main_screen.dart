import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/weather_map/presentation/weather_map_page.dart';

import 'components/bottom_navigation.dart';
import 'core/theme/theme_cubit.dart';
import 'features/current_weather/presentation/pages/current_weather_page.dart';
import 'features/forecast/presentation/pages/weather_forecast_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainPage> {
  int currentIndex = 0;

  final pages = [CurrentWeatherPage(), WeatherForecastPage(), WeatherMapPage()];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: IndexedStack(index: currentIndex, children: pages),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
        floatingActionButton: Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color:
                Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF1E1E1E)
                    : Colors.white,
          ),
          child: IconButton(
            padding: EdgeInsets.all(0),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
            icon: Icon(Icons.dark_mode, size: 20),
            color:
                Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : const Color(0xFF1E1E1E),
          ),
        ),
      ),
    );
  }
}
