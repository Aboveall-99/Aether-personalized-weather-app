import 'dart:convert';
import 'package:flutter/material.dart';

class WeatherSlot {
  final DateTime time;
  final double temperature;
  final int weatherCode;

  WeatherSlot({
    required this.time,
    required this.temperature,
    required this.weatherCode,
  });

  String get formattedHour {
    final int hour24 = time.hour;
    if (hour24 == 0) return "12 AM";
    if (hour24 == 12) return "12 PM";
    return hour24 > 12 ? "${hour24 - 12} PM" : "$hour24 AM";
  }

  IconData get icon => getWeatherIcon(weatherCode);
  Color get iconColor => getWeatherIconColor(weatherCode);
}

/// Maps a WMO weather code to a Material icon.
IconData getWeatherIcon(int code, {bool isDay = true}) {
  switch (code) {
    case 0: // Clear sky
      return isDay ? Icons.wb_sunny : Icons.nightlight_round;
    case 1:
    case 2: // Partly cloudy
      return isDay ? Icons.wb_cloudy : Icons.nights_stay;
    case 3: // Overcast
      return Icons.cloud;
    case 45:
    case 48: // Fog
      return Icons.foggy;
    case 51:
    case 53:
    case 55: // Drizzle
      return Icons.water_drop_outlined; // lighter version = light rain
    case 56:
    case 57: // Freezing drizzle
      return Icons.ac_unit;
    case 61:
    case 63:
    case 65: // Rain
      return Icons.water_drop; // solid droplet = proper rain
    case 66:
    case 67: // Freezing rain
      return Icons.ac_unit;
    case 71:
    case 73:
    case 75:
    case 77: // Snow
      return Icons.snowing;
    case 80:
    case 81:
    case 82: // Rain showers
      return Icons.water_drop;
    case 85:
    case 86: // Snow showers
      return Icons.ac_unit;
    case 95: // Thunderstorm
      return Icons.thunderstorm;
    case 96:
    case 99: // Thunderstorm with hail
      return Icons.thunderstorm;
    default:
      return Icons.help_outline;
  }
}

/// Maps a WMO weather code to a fitting color for its icon.
Color getWeatherIconColor(int code, {bool isDay = true}) {
  switch (code) {
    case 0: // Clear
      return isDay ? const Color(0xFFFFA726) : const Color(0xFF5C6BC0);
    case 1:
    case 2: // Partly cloudy
      return isDay ? const Color(0xFFFFB74D) : const Color(0xFF7986CB);
    case 3: // Overcast
      return const Color(0xFF90A4AE);
    case 45:
    case 48: // Fog
      return const Color(0xFFB0BEC5);
    case 51:
    case 53:
    case 55: // Drizzle
      return const Color(0xFF4FC3F7);
    case 56:
    case 57: // Freezing drizzle
      return const Color(0xFF81D4FA);
    case 61:
    case 63:
    case 65: // Rain
      return const Color(0xFF2196F3);
    case 66:
    case 67: // Freezing rain
      return const Color(0xFF64B5F6);
    case 71:
    case 73:
    case 75:
    case 77: // Snow
      return const Color(0xFF90CAF9);
    case 80:
    case 81:
    case 82: // Showers
      return const Color(0xFF1E88E5);
    case 85:
    case 86: // Snow showers
      return const Color(0xFFB3E5FC);
    case 95: // Thunderstorm
      return const Color(0xFF7E57C2);
    case 96:
    case 99: // Thunderstorm with hail
      return const Color(0xFF5E35B1);
    default:
      return const Color(0xFF9E9E9E);
  }
}

class SingleWeatherProcessor {
  List<WeatherSlot> _allForecasts = [];


  double _currentTemp = 0.0;
  int _currentWeatherCode = 0;
  bool _isDay = true;

  void parseJson(String rawJsonString) {
    try {
      final Map<String, dynamic> decodedData = jsonDecode(rawJsonString);
      final List<dynamic> timesList = decodedData['hourly']['time'];
      final List<dynamic> tempsList = decodedData['hourly']['temperature_2m'];
      final List<dynamic> codesList = decodedData['hourly']['weather_code'];

      _allForecasts = List.generate(timesList.length, (i) {
        return WeatherSlot(
          time: DateTime.parse(timesList[i]),
          temperature: (tempsList[i] as num).toDouble(),
          weatherCode: (codesList[i] as num).toInt(),
        );
      });


      final Map<String, dynamic> current = decodedData['current'];
      _currentTemp = (current['temperature_2m'] as num).toDouble();
      _currentWeatherCode = (current['weather_code'] as num).toInt();
      _isDay = current['is_day'] == 1;
    } catch (e) {
      print("Error parsing: $e");
    }
  }

  WeatherSlot _getHour(int hour24) {
    return _allForecasts.firstWhere(
          (slot) => slot.time.hour == hour24,
      orElse: () => WeatherSlot(
        time: DateTime.now(),
        temperature: 0.0,
        weatherCode: 0,
      ),
    );
  }

  WeatherSlot get midday12PM => _getHour(12);
  WeatherSlot get afternoon1PM => _getHour(13);
  WeatherSlot get afternoon2PM => _getHour(14);
  WeatherSlot get afternoon3PM => _getHour(15);
  WeatherSlot get afternoon4PM => _getHour(16);
  WeatherSlot get evening5PM => _getHour(17);

  IconData get midday12PMIcon => _getHour(12).icon;
  IconData get afternoon1PMIcon => _getHour(13).icon;
  IconData get afternoon2PMIcon => _getHour(14).icon;
  IconData get afternoon3PMIcon => _getHour(15).icon;
  IconData get afternoon4PMIcon => _getHour(16).icon;
  IconData get evening5PMIcon => _getHour(17).icon;


  Color get midday12PMIconColor => _getHour(12).iconColor;
  Color get afternoon1PMIconColor => _getHour(13).iconColor;
  Color get afternoon2PMIconColor => _getHour(14).iconColor;
  Color get afternoon3PMIconColor => _getHour(15).iconColor;
  Color get afternoon4PMIconColor => _getHour(16).iconColor;
  Color get evening5PMIconColor => _getHour(17).iconColor;


  double get currentTemp => _currentTemp;
  int get currentWeatherCode => _currentWeatherCode;
  bool get isDay => _isDay;
  IconData get currentIcon => getWeatherIcon(_currentWeatherCode, isDay: _isDay);
  Color get currentIconColor => getWeatherIconColor(_currentWeatherCode, isDay: _isDay);
}