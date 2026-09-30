import 'package:weather_app/features/search/domain/entities/search_entity.dart';

class SearchModel {
  String? name;
  double? lat;
  double? lon;
  String? country;
  String? state;

  SearchModel({this.name, this.lat, this.lon, this.country, this.state});

  SearchModel.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? '';
    lat = json['lat'] ?? 0;
    lon = json['lon'] ?? 0;
    country = json['country'] ?? '';
    state = json['state'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;

    data['lat'] = lat;
    data['lon'] = lon;
    data['country'] = country;
    data['state'] = state;
    return data;
  }

  SearchEntity toEntity() {
    return SearchEntity(
      name: name,
      lat: lat,
      lon: lon,
      country: country,
      state: state,
    );
  }
}
