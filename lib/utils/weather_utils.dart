import 'package:flutter/material.dart';
import 'package:weather_app/utils/colors.dart';

class WeatherHelpers {
  
  static Map<String, dynamic> getWeatherInfo(int code) {
    if (code == 0) {
      return {'icon': Icons.wb_sunny, 'text': 'Ясно', 'color': AppColor.amber};
    }
    if (code == 1 || code == 2) {
      return {
        'icon': Icons.wb_cloudy,
        'text': 'Малооблачно',
        'color': AppColor.iconBlue,
      };
    }
    if (code == 3) {
      return {'icon': Icons.cloud, 'text': 'Пасмурно', 'color': AppColor.iconBlue};
    }
    if (code >= 45 && code <= 48) {
      return {'icon': Icons.foggy, 'text': 'Туман', 'color': AppColor.iconBlue};
    }
    if (code >= 51 && code <= 67) {
      return {
        'icon': Icons.water_drop,
        'text': 'Дождь',
        'color': AppColor.iconBlue,
      };
    }
    if (code >= 71 && code <= 77) {
      return {'icon': Icons.ac_unit, 'text': 'Снег', 'color': AppColor.iconBlue};
    }
    if (code >= 80 && code <= 82) {
      return {
        'icon': Icons.thunderstorm,
        'text': 'Ливень',
        'color': AppColor.iconBlue,
      };
    }
    if (code >= 85 && code <= 86) {
      return {
        'icon': Icons.cloudy_snowing,
        'text': 'Мокрый снег',
        'color': AppColor.iconBlue,
      };
    }
    if (code >= 95) {
      return {'icon': Icons.flash_on, 'text': 'Гроза', 'color': AppColor.iconBlue};
    }
    return {
      'icon': Icons.cloud_queue,
      'text': 'Переменная\nоблачность',
      'color': AppColor.iconBlue,
    };
  }


  static String getWindDirection(double degrees) {
    if (degrees >= 337.5 || degrees < 22.5) return 'С';
    if (degrees >= 22.5 && degrees < 67.5) return 'СВ';
    if (degrees >= 67.5 && degrees < 112.5) return 'В';
    if (degrees >= 112.5 && degrees < 157.5) return 'ЮВ';
    if (degrees >= 157.5 && degrees < 202.5) return 'Ю';
    if (degrees >= 202.5 && degrees < 247.5) return 'ЮЗ';
    if (degrees >= 247.5 && degrees < 292.5) return 'З';
    return 'СЗ';
  }


  static String formatDate(String isoDate) {
    final date = DateTime.parse(isoDate);
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря',
    ];
    return '${date.day} ${months[date.month - 1]}';
  }


  static String getDayOfWeek(String isoDate, int index) {
    if (index == 0) return 'Сегодня';
    final date = DateTime.parse(isoDate);
    const days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    return days[date.weekday - 1];
  }
}