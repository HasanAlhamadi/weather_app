import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/WeatherModel.dart';

class Weatherinfo extends StatelessWidget {
  final Weather? _weather;

  const Weatherinfo({super.key, required Weather? weahter})
    : _weather = weahter;

  // Get weather animation based on condition
  String _getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/sunny.json'; // Default to sunny
    switch (mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return 'assets/animation/cloudy.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
      case 'thunderstorm':
        return 'assets/animation/rainy.json';
      case 'clear':
        return 'assets/animation/sunny.json';
      default:
        return 'assets/animation/sunny.json';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: // City name
      Text(
        _weather!.cityName,
        style: const TextStyle(
          color: Color.fromARGB(255, 0, 209, 245),
          fontSize: 20,
        ),
      ),
      title: // Temperature in C
      Text(
        '${_weather.temperature.round()}C',
        style: const TextStyle(
          color: Color.fromARGB(255, 197, 255, 240),
          fontSize: 20,
        ),
      ),
      subtitle: // Main condition
      Text(
        _weather.mainCondition,
        style: const TextStyle(
          color: Color.fromARGB(255, 255, 242, 197),
          fontSize: 20,
        ),
      ),
      trailing: // Weather animation
      SizedBox(
        child: Lottie.asset(_getWeatherAnimation(_weather.mainCondition)),
      ),
    );
  }
}
