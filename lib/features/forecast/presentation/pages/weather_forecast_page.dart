import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/forecast/presentation/widgets/five_days_forecast.dart';
import 'package:weather_app/features/forecast/presentation/widgets/hourly_forecast.dart';
import 'package:weather_app/features/forecast/presentation/widgets/rain_outlook.dart';
import 'package:weather_app/features/forecast/utils/weather_forecast_extensions.dart';

import '../../utils/weather_forecast_ui_helper.dart';
import '../cubits/weather_forecase_states.dart';
import '../cubits/weather_forecast_cubit.dart';
import '../widgets/temperature_trend_chart.dart';
import '../widgets/weather_header.dart';

class WeatherForecastPage extends StatefulWidget {
  const WeatherForecastPage({super.key});

  @override
  State<WeatherForecastPage> createState() => _HomePageState();
}

class _HomePageState extends State<WeatherForecastPage>
    with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    super.initState();
    getWeatherForecastData();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocBuilder<WeatherForecastCubit, WeatherForecastState>(
      builder: (context, state) {
        if (state is WeatherForecastLoadedState) {
          final todaysForecastList = WeatherForecastUiHelper.getForecastByDates(
            forecasts: state.weatherForecastEntityList,
            dateTime: DateTime.now(),
          );

          final low = state.weatherForecastEntityList.globalMin;
          final high = state.weatherForecastEntityList.globalMax;
          final avgTemp = state.weatherForecastEntityList.averageTemp;
          final dateList = state.weatherForecastEntityList.distinctDates;

          final dominantForecast = WeatherForecastUiHelper.getDominantForecast(
            state.weatherForecastEntityList,
          );

          final avgWeatherTitle = dominantForecast.weatherTitle;

          final avgWeatherIcon = dominantForecast.weatherIcon;

          final dailyForecasts = WeatherForecastUiHelper.getDailyForecasts(
            state.weatherForecastEntityList,
          );

          return Container(
            margin: EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  searchBar(state: state),

                  WeatherHeader(
                    avgWeatherIcon: avgWeatherIcon ?? "",
                    avgTemp: avgTemp,
                    avgWeatherTitle: avgWeatherTitle ?? "",
                    low: low,
                    high: high,
                  ),

                  HourlyForecast(todaysForecastList: todaysForecastList),

                  TemperatureTrendChart(
                    low: low,
                    high: high,
                    dateList: dateList,
                    weatherForecastEntityList: state.weatherForecastEntityList,
                  ),

                  FiveDaysForecast(
                    dailyForecasts: dailyForecasts,
                    weatherForecastEntityList: state.weatherForecastEntityList,
                    low: low,
                    high: high,
                  ),

                  RainOutlook(dailyForecasts: dailyForecasts),
                ],
              ),
            ),
          );
        } else if (state is WeatherForecastErrorState) {
          return Text(state.message);
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  void getWeatherForecastData({double? lat, double? lon}) {
    WeatherForecastCubit weatherForecastCubit =
        context.read<WeatherForecastCubit>();
    weatherForecastCubit.getWeatherForecastData(lat: lat, lon: lon);
  }

  @override
  bool get wantKeepAlive => true;

  Widget searchBar({required WeatherForecastLoadedState state}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 12,
                color: Colors.deepPurple,
              ),
              Text(
                state.weatherForecastEntityList.first.city.toString(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
        ),

        IconButton(
          padding: EdgeInsets.only(bottom: 25),
          onPressed: () async {},
          icon: Icon(
            Icons.search,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
