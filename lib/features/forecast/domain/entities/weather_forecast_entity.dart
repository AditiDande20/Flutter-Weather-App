class WeatherForecastEntity {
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
  final int? cloud;
  final int? dateTime;
  final double? pop;
  final String? pod;
  final String? dateTimeText;
  final String? city;
  final String? country;

  const WeatherForecastEntity({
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
    this.cloud,
    this.dateTime,
    this.pop,
    this.pod,
    this.dateTimeText,
    this.city,
    this.country,
  });
}
