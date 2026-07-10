import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/ForecastWeatherModel.dart';
import 'package:weather_app/models/WeatherModel.dart';
import 'package:weather_app/services/LocationService.dart';
import 'package:weather_app/services/WeatherService.dart';
import 'package:weather_app/widgets/ForecastWeatherInfo.dart';
import 'package:weather_app/widgets/SearchBar.dart';
import 'package:weather_app/widgets/WeatherInfo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Define services
  final _weatherService = WeatherService('YOUR_API_KEY');
  final _locationSetvice = LocationService();
  // Define used variables
  bool _isLoading = true; // Flag to control UI visibility
  late Position _position;
  Weather? _weather; // Object for the current Weahter
  List<ForecastWeather>? _forecastWeathers; // Objects list for the forecast
  String? _cityName; // Store entered city name by the updateCityName function

  // Callback function to get the city name for the search bar
  void _updateCityName(String cityName) {
    _cityName = cityName;
  }

  // Fetch the weather data
  Future<void> _fetchWeather() async {
    try {
      // this if condition to make the city location the default
      if (_cityName == null || _cityName!.isEmpty) {
        // Get current city
        _position = await _locationSetvice.getCurrentLocation();
        // Get current weather from the city coordinate
        final Weather weather = await _weatherService.getCurrentWeather(
          _position,
        );
        // Get the forecast weather for the same city
        final List<ForecastWeather> forecastWeathers = await _weatherService
            .getForecastWeather(_position);
        setState(() {
          _weather = weather;
          _forecastWeathers = forecastWeathers;
          _isLoading = false; // Data fetched, set loading to false
        });
      } else {
        // Get current weather from the city name
        final Weather weather = await _weatherService.getCurrentWeather(
          _cityName,
        );
        // Get the forecast weather for the same city
        final List<ForecastWeather> forecastWeathers = await _weatherService
            .getForecastWeather(_cityName);
        setState(() {
          _weather = weather;
          // empty city name so when seraching again empty shows the current location
          _cityName = null;
          _forecastWeathers = forecastWeathers;
        });
      }
    } catch (e) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: Text(e.toString()),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(173, 71, 70, 70),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator() // Show loading indicator
            : Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Searchbar(
                    onCityNameChanged: _updateCityName,
                    fetchWeather: _fetchWeather,
                  ),
                  const Divider(
                    color: Colors.white,
                    height: 10,
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                  ),
                  Weatherinfo(weahter: _weather),
                  const Divider(
                    color: Colors.white,
                    height: 10,
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                  ),
                  Forecastweatherinfo(forecastWeathers: _forecastWeathers),
                ],
              ),
      ),
    );
  }
}
