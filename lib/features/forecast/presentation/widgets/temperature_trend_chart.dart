import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/features/forecast/domain/entities/weather_forecast_entity.dart';

import '../../components/temperature_chart_widget.dart';
import '../../utils/weather_forecast_ui_helper.dart';

class TemperatureTrendChart extends StatefulWidget {
  final List<String> dateList;
  final List<WeatherForecastEntity> weatherForecastEntityList;
  final double low;
  final double high;

  const TemperatureTrendChart({
    super.key,
    required this.dateList,
    required this.weatherForecastEntityList,
    required this.low,
    required this.high,
  });

  @override
  State<TemperatureTrendChart> createState() => _TemperatureTrendChartState();
}

class _TemperatureTrendChartState extends State<TemperatureTrendChart> {
  int selectedDayIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.show_chart,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Text(
              "Temperature Trend",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        const SizedBox(height: 5),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedDayIndex;
                    final now = DateTime.now();

                    return ChoiceChip(
                      showCheckmark: false,
                      label:
                          WeatherForecastUiHelper.isSameMonthAndDay(
                                DateFormat(
                                  'dd MMM',
                                ).parse(widget.dateList[index]),
                                DateTime(now.year, now.month, now.day),
                              )
                              ? Text("Today")
                              : WeatherForecastUiHelper.isTomorrow(
                                DateFormat(
                                  'dd MMM',
                                ).parse(widget.dateList[index]),
                              )
                              ? Text("Tomorrow")
                              : Text(widget.dateList[index]),
                      selected: isSelected,
                      padding: EdgeInsets.all(2),

                      selectedColor: Colors.transparent,

                      side: BorderSide(
                        color:
                            isSelected
                                ? Colors.deepPurple
                                : Theme.of(
                                  context,
                                ).colorScheme.secondary.withAlpha(50),
                      ),

                      labelStyle: TextStyle(
                        color:
                            isSelected
                                ? Colors.deepPurple
                                : Theme.of(context).colorScheme.secondary,
                      ),

                      onSelected: (_) {
                        setState(() {
                          selectedDayIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              TemperatureChart(
                minY: widget.low - 2,
                maxY: widget.high + 2,
                forecasts: WeatherForecastUiHelper.getForecastByDates(
                  forecasts: widget.weatherForecastEntityList,
                  dateTime: DateFormat(
                    'dd MMM',
                  ).parse(widget.dateList[selectedDayIndex]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
