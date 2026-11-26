import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/data/json_parser.dart';
import 'package:weather_app/utils/colors.dart';
import 'package:weather_app/utils/text_styles.dart';
import 'package:weather_app/utils/weather_utils.dart';
import 'package:weather_app/widgets/custom_btn.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({
    super.key,
    required this.lat,
    required this.lon,
    required this.cityName,
  });

  final double lat;
  final double lon;
  final String cityName;

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  List<Map<String, dynamic>> _dailyForecast = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchForecast();
  }

  Future<void> _fetchForecast() async {
    final url =
        'https://api.open-meteo.com/v1/forecast?latitude=${widget.lat}&longitude=${widget.lon}&daily=temperature_2m_max,temperature_2m_min,weather_code&timezone=auto&forecast_days=10';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final weatherData = WeatherData.fromJson(jsonDecode(response.body));
        final daily = weatherData.daily;
        if (daily == null || daily.time == null) {
          throw Exception('Нет данных daily');
        }

        final forecast = <Map<String, dynamic>>[];
        for (int i = 0; i < daily.time!.length; i++) {
          forecast.add({
            'date': daily.time![i],
            'code': (daily.weatherCode?[i] ?? 0).toInt(),
            'max': daily.temperature2mMax?[i] ?? 0.0,
            'min': daily.temperature2mMin?[i] ?? 0.0,
          });
        }

        setState(() {
          _dailyForecast = forecast;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Ошибка загрузки прогноза: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColor.gradientTop, AppColor.gradientBottom],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_ios_new,
                      iconSize: 18,
                      onTap: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          widget.cityName,
                          style: AppTextStyle.cityTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (_isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _dailyForecast.length,
                    itemBuilder: (context, index) {
                      final dayData = _dailyForecast[index];
                      final weather = WeatherHelpers.getWeatherInfo(
                        dayData['code'],
                      );
                      final isToday = index == 0;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 68,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isToday ? Colors.white : Colors.white.withAlpha(50),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 80,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    WeatherHelpers.getDayOfWeek(
                                      dayData['date'],
                                      index,
                                    ),
                                    style: AppTextStyle.forecastDay.copyWith(
                                      color: isToday
                                          ? AppColor.darkBlue
                                          : Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    WeatherHelpers.formatDate(dayData['date']),
                                    style: AppTextStyle.forecastDate.copyWith(
                                      color: isToday
                                          ? AppColor.textSoft
                                          : Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Icon(
                              weather['icon'],
                              size: 32,
                              color: isToday ? AppColor.primaryBlue : Colors.white,
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Text(
                                weather['text'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.forecastDesc.copyWith(
                                  color: isToday
                                      ? AppColor.textSoft
                                      : Colors.white70,
                                ),
                              ),
                            ),

                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${dayData['max'].round()}°',
                                  style: AppTextStyle.forecastMax.copyWith(
                                    color: isToday
                                        ? AppColor.darkBlue
                                        : Colors.white,
                                  ),
                                ),
                                Text(
                                  '${dayData['min'].round()}°',
                                  style: AppTextStyle.forecastMin.copyWith(
                                    color: isToday
                                        ? AppColor.textSoft
                                        : Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}