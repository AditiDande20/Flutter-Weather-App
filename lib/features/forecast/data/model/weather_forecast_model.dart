import '../../domain/entities/weather_forecast_entity.dart';

class WeatherForecastModel {
  final String? cod;
  final int? message;
  final int? cnt;
  final List<ForecastItemModel>? list;
  final CityModel? city;

  WeatherForecastModel({
    this.cod,
    this.message,
    this.cnt,
    this.list,
    this.city,
  });

  factory WeatherForecastModel.fromJson(Map<String, dynamic> json) {
    return WeatherForecastModel(
      cod: json['cod'],
      message: json['message'],
      cnt: json['cnt'],
      list:
          (json['list'] as List?)
              ?.map((e) => ForecastItemModel.fromJson(e))
              .toList(),
      city: json['city'] != null ? CityModel.fromJson(json['city']) : null,
    );
  }

  List<WeatherForecastEntity> toEntityList() {
    return list
            ?.map(
              (forecastItemModel) => forecastItemModel.toEntity(
                cityName: city?.name,
                country: city?.country,
              ),
            )
            .toList() ??
        [];
  }
}

class ForecastItemModel {
  final int? dt;
  final MainModel? main;
  final List<WeatherModel>? weather;
  final CloudsModel? clouds;
  final WindModel? wind;
  final int? visibility;
  final double? pop;
  final RainModel? rain;
  final SysModel? sys;
  final String? dtTxt;

  ForecastItemModel({
    this.dt,
    this.main,
    this.weather,
    this.clouds,
    this.wind,
    this.visibility,
    this.pop,
    this.rain,
    this.sys,
    this.dtTxt,
  });

  factory ForecastItemModel.fromJson(Map<String, dynamic> json) {
    return ForecastItemModel(
      dt: json['dt'],
      main: json['main'] != null ? MainModel.fromJson(json['main']) : null,
      weather:
          (json['weather'] as List?)
              ?.map((e) => WeatherModel.fromJson(e))
              .toList(),
      clouds:
          json['clouds'] != null ? CloudsModel.fromJson(json['clouds']) : null,
      wind: json['wind'] != null ? WindModel.fromJson(json['wind']) : null,
      visibility: json['visibility'],
      pop: (json['pop'] as num?)?.toDouble(),
      rain: json['rain'] != null ? RainModel.fromJson(json['rain']) : null,
      sys: json['sys'] != null ? SysModel.fromJson(json['sys']) : null,
      dtTxt: json['dt_txt'],
    );
  }

  WeatherForecastEntity toEntity({String? cityName, String? country}) {
    final weatherData =
        weather != null && weather!.isNotEmpty ? weather!.first : null;

    return WeatherForecastEntity(
      weatherId: weatherData?.id,
      weatherTitle: weatherData?.main,
      weatherDescription: weatherData?.description,
      weatherIcon: weatherData?.icon,

      temperature: main?.temp,
      feelsLikeTemperature: main?.feelsLike,
      minTemperature: main?.tempMin,
      maxTemperature: main?.tempMax,

      pressure: main?.pressure,
      humidity: main?.humidity,
      seaLevel: main?.seaLevel,
      groundLevel: main?.grndLevel,

      visibility: visibility,

      windSpeed: wind?.speed,
      windDegree: wind?.deg?.toDouble(),

      rain: rain?.threeH,

      cloud: clouds?.all,

      dateTime: dt,
      dateTimeText: dtTxt,

      pop: pop,

      pod: sys?.pod,
      city: cityName,
      country: country,
    );
  }
}

class MainModel {
  final double? temp;
  final double? feelsLike;
  final double? tempMin;
  final double? tempMax;
  final int? pressure;
  final int? seaLevel;
  final int? grndLevel;
  final int? humidity;
  final double? tempKf;

  MainModel({
    this.temp,
    this.feelsLike,
    this.tempMin,
    this.tempMax,
    this.pressure,
    this.seaLevel,
    this.grndLevel,
    this.humidity,
    this.tempKf,
  });

  factory MainModel.fromJson(Map<String, dynamic> json) {
    return MainModel(
      temp: (json['temp'] as num?)?.toDouble(),
      feelsLike: (json['feels_like'] as num?)?.toDouble(),
      tempMin: (json['temp_min'] as num?)?.toDouble(),
      tempMax: (json['temp_max'] as num?)?.toDouble(),
      pressure: json['pressure'],
      seaLevel: json['sea_level'],
      grndLevel: json['grnd_level'],
      humidity: json['humidity'],
      tempKf: (json['temp_kf'] as num?)?.toDouble(),
    );
  }
}

class WeatherModel {
  final int? id;
  final String? main;
  final String? description;
  final String? icon;

  WeatherModel({this.id, this.main, this.description, this.icon});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      id: json['id'],
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}

class CloudsModel {
  final int? all;

  CloudsModel({this.all});

  factory CloudsModel.fromJson(Map<String, dynamic> json) {
    return CloudsModel(all: json['all']);
  }
}

class WindModel {
  final double? speed;
  final int? deg;
  final double? gust;

  WindModel({this.speed, this.deg, this.gust});

  factory WindModel.fromJson(Map<String, dynamic> json) {
    return WindModel(
      speed: (json['speed'] as num?)?.toDouble(),
      deg: json['deg'],
      gust: (json['gust'] as num?)?.toDouble(),
    );
  }
}

class RainModel {
  final double? threeH;

  RainModel({this.threeH});

  factory RainModel.fromJson(Map<String, dynamic> json) {
    return RainModel(threeH: (json['3h'] as num?)?.toDouble());
  }
}

class SysModel {
  final String? pod;

  SysModel({this.pod});

  factory SysModel.fromJson(Map<String, dynamic> json) {
    return SysModel(pod: json['pod']);
  }
}

class CityModel {
  final int? id;
  final String? name;
  final CoordModel? coord;
  final String? country;
  final int? population;
  final int? timezone;
  final int? sunrise;
  final int? sunset;

  CityModel({
    this.id,
    this.name,
    this.coord,
    this.country,
    this.population,
    this.timezone,
    this.sunrise,
    this.sunset,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
      coord: json['coord'] != null ? CoordModel.fromJson(json['coord']) : null,
      country: json['country'],
      population: json['population'],
      timezone: json['timezone'],
      sunrise: json['sunrise'],
      sunset: json['sunset'],
    );
  }
}

class CoordModel {
  final double? lat;
  final double? lon;

  CoordModel({this.lat, this.lon});

  factory CoordModel.fromJson(Map<String, dynamic> json) {
    return CoordModel(
      lat: (json['lat'] as num?)?.toDouble(),
      lon: (json['lon'] as num?)?.toDouble(),
    );
  }
}
