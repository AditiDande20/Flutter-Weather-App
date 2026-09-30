class DailyForecast {
  final String day;
  final String icon;
  final double minTemp;
  final double maxTemp;
  final double rainProbability;
  final String summary;

  DailyForecast({
    required this.day,
    required this.icon,
    required this.minTemp,
    required this.maxTemp,
    required this.rainProbability,
    required this.summary,
  });
}
