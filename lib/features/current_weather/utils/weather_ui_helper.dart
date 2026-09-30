import 'package:flutter/material.dart';
import 'package:weather_app/features/current_weather/components/clear_sky_background.dart';
import 'package:weather_app/features/current_weather/components/cloudy_sky_background.dart';
import 'package:weather_app/features/current_weather/components/twinkling_star_widget.dart';
import 'package:weather_app/features/current_weather/utils/weather_type.dart';

import '../../../core/theme/app_colors.dart';
import '../components/lightning_widget.dart';
import '../components/rain_widget.dart';

class WeatherUiHelper {
  static const _nightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.nightSkyTop,
      AppColors.nightSkyMiddle,
      AppColors.nightSkyBottom,
    ],
  );

  static const _cloudyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.cloudySkyTop,
      AppColors.cloudySkyMiddle,
      AppColors.cloudySkyBottom,
    ],
  );

  static const _clearGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.clearSkyTop,
      AppColors.clearSkyMiddle,
      AppColors.clearSkyBottom,
    ],
  );
  static Gradient getBackgroundGradient({
    required String? weatherDescription,
    required String? icon,
  }) {
    var isNight = icon?.contains("n") ?? false;
    var weather = weatherDescription?.toLowerCase() ?? "";

    if (isNight) {
      return _nightGradient;
    } else if (weather.contains(WeatherType.rain.name) ||
        weather.contains(WeatherType.cloud.name)) {
      return _cloudyGradient;
    } else {
      return _clearGradient;
    }
  }

  static Widget getBackgroundWidget({
    required String? weatherDescription,
    required String? icon,
    required BuildContext context,
  }) {
    final isNight = icon?.contains("n") ?? false;
    var weather = weatherDescription?.toLowerCase() ?? "";

    /// RAIN
    if (weather.contains(WeatherType.rain.name)) {
      return Stack(children: [RainWidget(), LightningWidget()]);
    }

    /// CLOUDS
    if (weather.contains(WeatherType.cloud.name)) {
      return CloudySkyBackground(isNight: isNight);
    }

    /// CLEAR
    if (weather.contains(WeatherType.clear.name)) {
      return isNight
          ? TwinklingStars(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.height,
          )
          : ClearSkyBackground();
    }

    /// DEFAULT
    return const SizedBox.shrink();
  }
}
