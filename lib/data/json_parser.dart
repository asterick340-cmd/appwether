class WeatherData {
  double? latitude;
  double? longitude;
  double? generationtimeMs;
  int? utcOffsetSeconds;
  String? timezone;
  String? timezoneAbbreviation;
  double? elevation;
  HourlyUnits? hourlyUnits;
  Hourly? hourly;
  DailyUnits? dailyUnits;
  Daily? daily;

  WeatherData(
      {this.latitude,
      this.longitude,
      this.generationtimeMs,
      this.utcOffsetSeconds,
      this.timezone,
      this.timezoneAbbreviation,
      this.elevation,
      this.hourlyUnits,
      this.hourly,
      this.dailyUnits,
      this.daily});

  WeatherData.fromJson(Map<String, dynamic> json) {
    latitude = (json['latitude'] as num?)?.toDouble();
    longitude = (json['longitude'] as num?)?.toDouble();
    generationtimeMs = (json['generationtime_ms'] as num?)?.toDouble();
    utcOffsetSeconds = json['utc_offset_seconds'];
    timezone = json['timezone'];
    timezoneAbbreviation = json['timezone_abbreviation'];
    elevation = (json['elevation'] as num?)?.toDouble();
    
    hourlyUnits = json['hourly_units'] != null
        ? HourlyUnits.fromJson(json['hourly_units'])
        : null;
    hourly = json['hourly'] != null ? Hourly.fromJson(json['hourly']) : null;
    dailyUnits = json['daily_units'] != null
        ? DailyUnits.fromJson(json['daily_units'])
        : null;
    daily = json['daily'] != null ? Daily.fromJson(json['daily']) : null;
  }
}

class HourlyUnits {
  String? time;
  String? temperature2m;
  String? relativeHumidity2m;
  String? weatherCode;
  String? windSpeed10m;
  String? windDirection10m;
  String? pressureMsl;
  String? uvIndex;

  HourlyUnits(
      {this.time,
      this.temperature2m,
      this.relativeHumidity2m,
      this.weatherCode,
      this.windSpeed10m,
      this.windDirection10m,
      this.pressureMsl,
      this.uvIndex});

  HourlyUnits.fromJson(Map<String, dynamic> json) {
    time = json['time'];
    temperature2m = json['temperature_2m'];
    relativeHumidity2m = json['relative_humidity_2m'];
    weatherCode = json['weather_code'];
    windSpeed10m = json['wind_speed_10m'];
    windDirection10m = json['wind_direction_10m'];
    pressureMsl = json['pressure_msl'];
    uvIndex = json['uv_index'];
  }
}

class Hourly {
  List<String>? time;
  List<double>? temperature2m;
  List<double>? relativeHumidity2m;
  List<double>? weatherCode;
  List<double>? windSpeed10m;
  List<double>? windDirection10m;
  List<double>? pressureMsl;
  List<double>? uvIndex;

  Hourly(
      {this.time,
      this.temperature2m,
      this.relativeHumidity2m,
      this.weatherCode,
      this.windSpeed10m,
      this.windDirection10m,
      this.pressureMsl,
      this.uvIndex});

  Hourly.fromJson(Map<String, dynamic> json) {
    time = (json['time'] as List?)?.map((e) => e.toString()).toList();
    
    temperature2m = (json['temperature_2m'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    relativeHumidity2m = (json['relative_humidity_2m'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    weatherCode = (json['weather_code'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    windSpeed10m = (json['wind_speed_10m'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    windDirection10m = (json['wind_direction_10m'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    pressureMsl = (json['pressure_msl'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    uvIndex = (json['uv_index'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
  }
}

class DailyUnits {
  String? time;
  String? temperature2mMax;
  String? temperature2mMin;
  String? weatherCode;

  DailyUnits(
      {this.time,
      this.temperature2mMax,
      this.temperature2mMin,
      this.weatherCode});

  DailyUnits.fromJson(Map<String, dynamic> json) {
    time = json['time'];
    temperature2mMax = json['temperature_2m_max'];
    temperature2mMin = json['temperature_2m_min'];
    weatherCode = json['weather_code'];
  }
}

class Daily {
  List<String>? time;
  List<double>? temperature2mMax;
  List<double>? temperature2mMin;
  List<double>? weatherCode;

  Daily(
      {this.time,
      this.temperature2mMax,
      this.temperature2mMin,
      this.weatherCode});

  Daily.fromJson(Map<String, dynamic> json) {
    time = (json['time'] as List?)?.map((e) => e.toString()).toList();
    temperature2mMax = (json['temperature_2m_max'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    temperature2mMin = (json['temperature_2m_min'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
    weatherCode = (json['weather_code'] as List?)
        ?.map((e) => (e as num?)?.toDouble() ?? 0.0).toList();
  }
}