import 'package:dio/dio.dart';

class ApiService {
  static final baseURL = "https://api.openweathermap.org/";
  static final apiKey = "4e3b0635e6e9505aa5f380f60498cda8";

  static final currentWeatherUrl = "data/2.5/weather";
  static final weatherForecastUrl = "data/2.5/forecast";
  static final currentAirPollutionUrl = "data/2.5/air_pollution";
  static final airPollutionForecastUrl = "data/2.5/air_pollution/forecast";
  static final citySearchUrl = "geo/1.0/direct";

  static Dio getDio() {
    Dio dio = Dio();
    dio.options.baseUrl = baseURL;
    dio.options.contentType = "application/json";
    return dio;
  }
}
