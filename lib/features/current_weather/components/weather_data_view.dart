import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/current_weather/components/glass_card.dart';

import '../../../core/utility/date_time_helper.dart';
import '../../../core/utility/utitlity.dart';
import '../../air_pollution/domain/utils/air_quality_helper.dart';
import '../../air_pollution/presentation/cubit/air_pollution_cubit.dart';
import '../../air_pollution/presentation/states/air_pollution_states.dart';
import '../../search/domain/entities/search_entity.dart';
import '../../search/presentation/pages/search_page.dart';
import '../domain/entities/current_weather_entity.dart';
import '../presentation/cubits/current_weather_cubit.dart';
import '../utils/weather_type.dart';
import 'weather_info_item.dart';
import 'weather_stat_card.dart';

class WeatherDataView extends StatelessWidget {
  final CurrentWeatherEntity weather;
  final BuildContext context;

  const WeatherDataView({
    super.key,
    required this.weather,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    bool isClear =
        weather.weatherDescription?.contains(WeatherType.clear.name) ?? false;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: Colors.white,
                    ),
                    Text(
                      weather.cityName.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                padding: EdgeInsets.only(bottom: 20),
                onPressed: () async {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const SearchPage()),
                  // );

                  SearchEntity? citySearchEntity = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SearchPage()),
                  );

                  if (citySearchEntity != null) {
                    getCurrentWeatherData(
                      lat: citySearchEntity.lat,
                      lon: citySearchEntity.lon,
                    );
                  }
                },
                icon: const Icon(Icons.search, color: Colors.white),
              ),
            ],
          ),

          Container(
            margin: EdgeInsets.only(left: 20, top: 20),
            child: Text(
              DateTimeHelper.formatDateInDay(weather.dateTime),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 15,
                  ),
                ],
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.only(left: 20, bottom: 2),
            child: Text(
              "${weather.temperature?.round()}°",
              style: TextStyle(
                fontSize: 90,
                height: 0.9,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 15,
                  ),
                ],
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.only(left: 20, bottom: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Image.network(
                    "https://openweathermap.org/img/wn/${weather.weatherIcon}@4x.png",
                    width: 25,
                    height: 25,
                  ),
                ),
                SizedBox(width: 3),

                Text(
                  Utitlity.capitalize(weather.weatherDescription.toString()),
                  style: TextStyle(
                    fontSize: 20,
                    height: 1,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Container(
            margin: EdgeInsets.only(top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 1,
                  child: WeatherStatCard(
                    isClear: isClear,
                    title: "Real feel",
                    icon: "assets/icons/temperature.svg",
                    value: "${weather.feelsLikeTemperature?.round()}°",
                    unit: weather.feelsLikeTemperature != null ? "C" : "",
                  ),
                ),

                SizedBox(width: 7),
                Expanded(
                  flex: 1,
                  child: WeatherStatCard(
                    isClear: isClear,
                    title: "Pressure",
                    icon: "assets/icons/pressure.svg",
                    value: weather.pressure.toString(),
                    unit: "mbar",
                  ),
                ),

                SizedBox(width: 7),
                Expanded(
                  flex: 1,
                  child: WeatherStatCard(
                    isClear: isClear,
                    title: "Humidity",
                    icon: "assets/icons/humidity.svg",
                    value: weather.humidity.toString(),
                    unit: "%",
                  ),
                ),
              ],
            ),
          ),

          BlocBuilder<AirPollutionCubit, AirPollutionState>(
            builder: (context, aqiState) {
              final aqiValue =
                  aqiState is AirPollutionLoadedState
                      ? AirQualityHelper.getAirQualityText(
                        aqiState.airPollutionEntityList.first.aqi?.toInt(),
                      )
                      : "--";
              return Align(
                alignment: Alignment.center,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  width: MediaQuery.of(context).size.width / 1.7,
                  child: GlassCard(
                    isClear: isClear,
                    child: GridView.count(
                      padding: EdgeInsets.all(10),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 2.5,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      children: [
                        WeatherInfoItem(
                          icon: "assets/icons/temperature_min.svg",
                          title: "Min temp",
                          value: "${weather.minTemperature?.round()}°C",
                        ),
                        WeatherInfoItem(
                          icon: "assets/icons/temperature_max.svg",
                          title: "Max temp",
                          value: "${weather.maxTemperature?.round()}°C",
                        ),
                        WeatherInfoItem(
                          icon: "assets/icons/sunrise.svg",
                          title: "Sunrise",
                          value: DateTimeHelper.getHour(weather.sunrise),
                        ),
                        WeatherInfoItem(
                          icon: "assets/icons/sunset.svg",
                          title: "Sunset",
                          value: DateTimeHelper.getHour(weather.sunset),
                        ),
                        WeatherInfoItem(
                          icon: "assets/icons/leaf.svg",
                          title: "AQI",
                          value: aqiValue,
                        ),
                        WeatherInfoItem(
                          icon: "assets/icons/wind.svg",
                          title: "Wind speed",
                          value: "${weather.windSpeed?.round()} km/h",
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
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
}
