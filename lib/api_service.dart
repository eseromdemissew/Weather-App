import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<Map<String, dynamic>> fetchWeather(double lat, double lon) async {
    final url =
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m&hourly=temperature_2m,weather_code&timezone=auto';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Failed to load weather data');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> searchCity(String query) async {
    if (query.isEmpty) return [];
    final url =
        'https://geocoding-api.open-meteo.com/v1/search?name=$query&count=8&language=en&format=json';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['results'] ?? [];
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  String getWeatherCondition(int code) {
    if (code == 0) return 'Clear Sky';
    if (code >= 1 && code <= 3) return 'Partly Cloudy';
    if (code == 45 || code == 48) return 'Foggy';
    if (code >= 51 && code <= 67) return 'Light Rain';
    if (code >= 71 && code <= 77) return 'Snow Fall';
    if (code >= 80 && code <= 82) return 'Heavy Rain';
    if (code >= 95) return 'Thunderstorms';
    return 'Cloudy';
  }
}
