import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:weather_app/features/air_pollution/presentation/cubit/air_pollution_cubit.dart';
import 'package:weather_app/features/current_weather/components/weather_data_view.dart';
import 'package:weather_app/features/current_weather/presentation/cubits/current_weather_cubit.dart';

import '../../utils/weather_ui_helper.dart';
import '../cubits/current_weather_states.dart';

class CurrentWeatherPage extends StatefulWidget {
  const CurrentWeatherPage({super.key});

  @override
  State<CurrentWeatherPage> createState() => _CurrentWeatherPageState();
}

class _CurrentWeatherPageState extends State<CurrentWeatherPage>
    with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    getCurrentWeatherData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocConsumer<CurrentWeatherCubit, CurrentWeatherState>(
      builder: (context, state) {
        if (state is CurrentWeatherLoadedState) {
          return Stack(
            children: [
              // gradient
              Container(
                decoration: BoxDecoration(
                  gradient: WeatherUiHelper.getBackgroundGradient(
                    weatherDescription:
                        state.currentWeatherEntity.weatherDescription,
                    icon: state.currentWeatherEntity.weatherIcon,
                  ),
                ),
              ),

              // animation
              Positioned.fill(
                child: WeatherUiHelper.getBackgroundWidget(
                  context: context,
                  weatherDescription:
                      state.currentWeatherEntity.weatherDescription,
                  icon: state.currentWeatherEntity.weatherIcon,
                ),
              ),

              // weather data
              WeatherDataView(
                weather: state.currentWeatherEntity,
                context: context,
              ),
            ],
          );
        } else if (state is CurrentWeatherErrorState) {
          return Text(state.message);
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
      listener: (context, state) {},
    );
  }

  void getCurrentWeatherData({double? lat, double? lon}) {
    CurrentWeatherCubit currentWeatherCubit =
        context.read<CurrentWeatherCubit>();
    currentWeatherCubit.getCurrentWeatherData(lat: lat, lon: lon);
    getCurrentAirPollutionData();
  }

  void getCurrentAirPollutionData() {
    AirPollutionCubit airPollutionCubit = context.read<AirPollutionCubit>();
    airPollutionCubit.getCurrentAirPollution();
  }

  @override
  bool get wantKeepAlive => true;
}
