import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:weather_app/core/network/api_service.dart';

class WeatherMapPage extends StatefulWidget {
  const WeatherMapPage({super.key});

  @override
  State<WeatherMapPage> createState() => _WeatherMapPageState();
}

class _WeatherMapPageState extends State<WeatherMapPage> {
  String selectedLayer = "temp_new";
  late LatLng currentLocation;

  final List<Map<String, String>> weatherLayers = [
    {"title": "Temp", "layer": "temp_new"},

    {"title": "Rain", "layer": "precipitation_new"},

    {"title": "Wind", "layer": "wind_new"},

    {"title": "Clouds", "layer": "clouds_new"},

    {"title": "Pressure", "layer": "pressure_new"},
  ];

  @override
  void initState() {
    getCurrentLocation();

    super.initState();
  }

  Future<void> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: const Text("Weather Map"),
      ),

      body: Column(
        children: [
          /// Chips
          Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            height: 60,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,

              itemCount: weatherLayers.length,

              itemBuilder: (context, index) {
                final item = weatherLayers[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),

                  child: ChoiceChip(
                    side: BorderSide(
                      color:
                          selectedLayer == item["layer"]
                              ? Colors.deepPurple
                              : Theme.of(
                                context,
                              ).colorScheme.secondary.withAlpha(50),
                    ),

                    labelStyle: TextStyle(
                      color:
                          selectedLayer == item["layer"]
                              ? Colors.white
                              : Theme.of(context).colorScheme.secondary,
                    ),
                    label: Text(item["title"]!),
                    showCheckmark: false,

                    selected: selectedLayer == item["layer"],
                    selectedColor: Colors.deepPurple,

                    onSelected: (value) {
                      setState(() {
                        selectedLayer = item["layer"]!;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          /// Map
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: currentLocation,
                initialZoom: 10,
              ),

              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                  userAgentPackageName: 'com.example.weatherapp',
                ),

                TileLayer(
                  urlTemplate:
                      'https://tile.openweathermap.org/map/$selectedLayer/{z}/{x}/{y}.png?appid=${ApiService.apiKey}&ts=${DateTime.now().millisecondsSinceEpoch}',

                  userAgentPackageName: 'com.example.weatherapp',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
