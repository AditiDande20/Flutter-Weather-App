class CurrentWeatherEntity {
  final double? latitude;
  final double? longitude;
  final int? weatherId;
  final String? weatherTitle;
  final String? weatherDescription;
  final String? weatherIcon;
  final double? temperature;
  final double? feelsLikeTemperature;
  final double? minTemperature;
  final double? maxTemperature;
  final int? pressure;
  final int? humidity;
  final int? seaLevel;
  final int? groundLevel;
  final int? visibility;
  final double? windSpeed;
  final double? windDegree;
  final double? rain;
  final double? snow;
  final int? cloud;

  final int? dateTime;

  final String? countryCode;

  final int? sunrise;
  final int? sunset;

  final int? timezone;
  final int? cityId;

  final String? cityName;

  const CurrentWeatherEntity({
    this.latitude,
    this.longitude,
    this.weatherId,
    this.weatherTitle,
    this.weatherDescription,
    this.weatherIcon,
    this.temperature,
    this.feelsLikeTemperature,
    this.minTemperature,
    this.maxTemperature,
    this.pressure,
    this.humidity,
    this.seaLevel,
    this.groundLevel,
    this.visibility,
    this.windSpeed,
    this.windDegree,
    this.rain,
    this.snow,
    this.cloud,
    this.dateTime,
    this.countryCode,
    this.sunrise,
    this.sunset,
    this.timezone,
    this.cityId,
    this.cityName,
  });
}
