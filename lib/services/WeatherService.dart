import 'dart:convert';

import 'package:weather_app/models/ForecastWeatherModel.dart';
import 'package:weather_app/models/WeatherModel.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey;

  WeatherService(this.apiKey);

  Future<Weather> getCurrentWeather(dynamic city) async {
    const String BASE_URL = 'https://api.openweathermap.org/data/2.5/weather';

    //giving the url the city name from location cause error in the url structure,
    //if it is pasted in the brower: q=صنعاء%E2%80%8E
    //but it works with entered text or coordinates.
    // final url = '$BASE_URL?q=$cityName&appid=$apiKey&units=metric';
    final String url;
    if (city is String) {
      url = '$BASE_URL?q=$city&appid=$apiKey&units=metric';
    } else {
      url =
          '$BASE_URL?lat=${city.latitude}&lon=${city.longitude}&appid=$apiKey&units=metric';
    }

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load the weather');
    }
  }

  Future<List<ForecastWeather>> getForecastWeather(dynamic city) async {
    const String BASE_URL = 'https://api.openweathermap.org/data/2.5/forecast';

    //giving the url the city name from location cause error in the url structure,
    //if it is pasted in the brower: q=صنعاء%E2%80%8E
    //but it works with entered text or coordinates.
    // final url = '$BASE_URL?q=$cityName&appid=$apiKey&units=metric';
    final String url;
    if (city is String) {
      url = '$BASE_URL?q=$city&appid=$apiKey&units=metric';
    } else {
      url =
          '$BASE_URL?lat=${city.latitude}&lon=${city.longitude}&appid=$apiKey&units=metric';
    }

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
