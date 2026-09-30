import 'package:weather_app/features/air_pollution/domain/entities/air_pollution_entity.dart';

class AirPollutionModel {
  Coord? coord;
  List<MainModelList>? list;

  AirPollutionModel({this.coord, this.list});

  AirPollutionModel.fromJson(Map<String, dynamic> json) {
    coord = json['coord'] != null ? Coord.fromJson(json['coord']) : null;
    if (json['list'] != null) {
      list = <MainModelList>[];
      json['list'].forEach((v) {
        list!.add(MainModelList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (coord != null) {
      data['coord'] = coord!.toJson();
    }
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  List<AirPollutionEntity> toEntityList() {
    return list?.map((item) => item.toEntity()).toList() ?? [];
  }
}

class Coord {
  double? lon;
  double? lat;

  Coord({this.lon, this.lat});

  Coord.fromJson(Map<String, dynamic> json) {
    lon = json['lon'];
    lat = json['lat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lon'] = lon;
    data['lat'] = lat;
    return data;
  }
}

class MainModelList {
  Main? main;
  Components? components;
  int? dt;

  MainModelList({this.main, this.components, this.dt});

  MainModelList.fromJson(Map<String, dynamic> json) {
    main = json['main'] != null ? Main.fromJson(json['main']) : null;
    components =
        json['components'] != null
            ? Components.fromJson(json['components'])
            : null;
    dt = json['dt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (main != null) {
      data['main'] = main!.toJson();
    }
    if (components != null) {
      data['components'] = components!.toJson();
    }
    data['dt'] = dt;
    return data;
  }

  AirPollutionEntity toEntity() {
    return AirPollutionEntity(
      dateTime: dt,

      aqi: main?.aqi?.toDouble(),

      co: components?.co,
      no: components?.no,
      no2: components?.no2,
      o3: components?.o3,
      so2: components?.so2,
      pm2_5: components?.pm25,
      pm10: components?.pm10,
      nh3: components?.nh3,
    );
  }
}

class Main {
  int? aqi;

  Main({this.aqi});

  Main.fromJson(Map<String, dynamic> json) {
    aqi = json['aqi'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['aqi'] = aqi;
    return data;
  }
}

class Components {
  double? co;
  double? no;
  double? no2;
  double? o3;
  double? so2;
  double? pm25;
  double? pm10;
  double? nh3;

  Components({
    this.co,
    this.no,
    this.no2,
    this.o3,
    this.so2,
    this.pm25,
    this.pm10,
    this.nh3,
  });

  Components.fromJson(Map<String, dynamic> json) {
    co = (json['co'] as num?)?.toDouble();

    no = (json['no'] as num?)?.toDouble();

    no2 = (json['no2'] as num?)?.toDouble();

    o3 = (json['o3'] as num?)?.toDouble();

    so2 = (json['so2'] as num?)?.toDouble();

    pm25 = (json['pm2_5'] as num?)?.toDouble();

    pm10 = (json['pm10'] as num?)?.toDouble();

    nh3 = (json['nh3'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['co'] = co;
    data['no'] = no;
    data['no2'] = no2;
    data['o3'] = o3;
    data['so2'] = so2;
    data['pm2_5'] = pm25;
    data['pm10'] = pm10;
    data['nh3'] = nh3;
    return data;
  }
}
