import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/models/ForecastWeatherModel.dart';
import 'package:weather_app/models/WeatherModel.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  String get _apiKey => dotenv.get('OWM_API_KEY');
  String get _baseUrl => dotenv.get('OWM_BASE_URL');

  String _buildUrl(String endpoint, dynamic city) {
    final params = city is String
        ? 'q=$city'
        : 'lat=${city.latitude}&lon=${city.longitude}';
    return '$_baseUrl/$endpoint?$params&appid=$_apiKey&units=metric';
  }

  Future<Weather> getCurrentWeather(dynamic city) async {
    final url = _buildUrl('weather', city);

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load the weather');
    }
  }

  Future<List<ForecastWeather>> getForecastWeather(dynamic city) async {
    final url = _buildUrl('forecast', city);

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);
      final List<ForecastWeather> forecastWeathers = (jsonData['list'] as List)
          .map((weatherData) {
            return ForecastWeather(
              dateTime: DateTime.parse(weatherData['dt_txt']),
              temperature: weatherData['main']['temp'].toDouble(),
              mainCondition: weatherData['weather'][0]['main'],
            );
          })
          .toList();

      return forecastWeathers;
    } else {
      throw Exception('Failed to load forecast weather');
    }
  }
}
