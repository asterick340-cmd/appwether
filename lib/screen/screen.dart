import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/data/cities_data.dart';
import 'package:weather_app/data/json_parser.dart';
import 'package:weather_app/screen/city_screen.dart';
import 'package:weather_app/screen/days_page.dart';
import 'package:weather_app/utils/colors.dart';
import 'package:weather_app/utils/text_styles.dart';
import 'package:weather_app/utils/weather_utils.dart';
import 'package:weather_app/widgets/custom_btn.dart';
import 'package:weather_app/widgets/weather_info_badge.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Map<String, dynamic> _selectedCity = cityList[0];

  double? _currentTemp;
  double? _humidity;
  double? _windSpeed;
  double? _windDirection;
  double? _pressure;
  double? _weatherCode;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCurrentWeather();
  }

  Future<void> _fetchCurrentWeather() async {
    setState(() => _isLoading = true);
    final url = _selectedCity['url'];

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) {
        throw Exception('Ошибка сервера: ${response.statusCode}');
      }

      final weatherData = WeatherData.fromJson(jsonDecode(response.body));
      final hourly = weatherData.hourly;
      if (hourly == null || hourly.time == null) {
        throw Exception('Нет данных hourly');
      }

      final times = hourly.time!;
      final now = DateTime.now();
      int currentHourIndex = 0;
      for (int i = 0; i < times.length; i++) {
        final t = DateTime.parse(times[i]);
        if (t.hour == now.hour && t.day == now.day) {
          currentHourIndex = i;
          break;
        }
      }

      setState(() {
        _currentTemp = hourly.temperature2m?[currentHourIndex];
        _humidity = hourly.relativeHumidity2m?[currentHourIndex];
        _windSpeed = hourly.windSpeed10m?[currentHourIndex];
        _windDirection = hourly.windDirection10m?[currentHourIndex];
        _pressure = hourly.pressureMsl?[currentHourIndex];
        _weatherCode = hourly.weatherCode?[currentHourIndex];
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Ошибка загрузки: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка загрузки: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherInfo = WeatherHelpers.getWeatherInfo(
      _weatherCode?.toInt() ?? 0,
    );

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
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
              : Column(
                  children: [
                Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              final selected = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CitySelectionScreen(
                                    currentCity: _selectedCity['name'],
                                  ),
                                ),
                              );
                              if (selected != null) {
                                setState(() => _selectedCity = selected);
                                _fetchCurrentWeather();
                              }
                            },
                            child: Container(
                              height: 44,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(40),
                                borderRadius: BorderRadius.circular(90),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _selectedCity['name'],
                                    style: AppTextStyle.cityButton,
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),
                          const RoundIconButton(
                            icon: Icons.settings,
                            iconSize: 22,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
                    Icon(
                      weatherInfo['icon'],
                      size: 80,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_currentTemp?.round() ?? '--'}°',
                      style: AppTextStyle.bigTemp,
                    ),
                    Text(
                      weatherInfo['text'],
                      style: AppTextStyle.weatherText,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ощущается как ${_currentTemp?.round() ?? '--'}°',
                      style: AppTextStyle.feelsLike,
                    ),

                    const Spacer(),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(40),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          WeatherChip(
                            icon: Icons.air,
                            iconColor: Colors.white,
                            label: 'Ветер',
                            value: '${_windSpeed?.round() ?? '--'} м/с',
                            extra: WeatherHelpers.getWindDirection(
                              _windDirection ?? 0,
                            ),
                          ),
                          const Divider(color: Colors.white24, height: 1),
                          WeatherChip(
                            icon: Icons.water_drop,
                            iconColor: Colors.white,
                            label: 'Влажность',
                            value: '${_humidity?.round() ?? '--'}%',
                          ),
                          const Divider(color: Colors.white24, height: 1),
                          WeatherChip(
                            icon: Icons.speed,
                            iconColor: Colors.white,
                            label: 'Давление',
                            value: '${_pressure?.round() ?? '--'} мм',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForecastScreen(
                              lat: _selectedCity['lat'],
                              lon: _selectedCity['lon'],
                              cityName: _selectedCity['name'],
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.calendar_month,
                              size: 22,
                              color: AppColor.darkBlue,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Прогноз на 10 дней',
                              style: AppTextStyle.forecastButton,
                            ),
                            SizedBox(width: 6),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: AppColor.darkBlue,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
        ),
      ),
    );
  }
}