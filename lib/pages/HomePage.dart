import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/ForecastWeatherModel.dart';
import 'package:weather_app/models/WeatherModel.dart';
import 'package:weather_app/services/LocationService.dart';
import 'package:weather_app/services/WeatherService.dart';
import 'package:weather_app/state/weather_state.dart';
import 'package:weather_app/widgets/ForecastWeatherInfo.dart';
import 'package:weather_app/widgets/SearchBar.dart';
import 'package:weather_app/widgets/WeatherInfo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Services
  final _weatherService = WeatherService();
  final _locationService = LocationService();

  // Single source of truth — replaces _isLoading, _weather, _forecastWeathers
  WeatherState _state = const WeatherLoading();

  // Transient data (not part of UI state)
  String? _cityName;
  late Position _position;

  void _updateCityName(String cityName) {
    _cityName = cityName;
  }

  Future<void> _fetchWeather() async {
    // Enter loading state
    setState(() => _state = const WeatherLoading());

    try {
      final Weather weather;
      final List<ForecastWeather> forecast;

      if (_cityName == null || _cityName!.isEmpty) {
        _position = await _locationService.getCurrentLocation();
        weather = await _weatherService.getCurrentWeather(_position);
        forecast = await _weatherService.getForecastWeather(_position);
      } else {
        weather = await _weatherService.getCurrentWeather(_cityName);
        forecast = await _weatherService.getForecastWeather(_cityName);
        _cityName = null; // Reset so next empty search uses GPS
      }

      setState(() {
        _state = WeatherLoaded(current: weather, forecast: forecast);
      });
    } catch (e) {
      // Enter error state — UI handles display, no popup needed
      setState(() => _state = WeatherError(e.toString()));
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  /// Builds the weather content. Extracted so LayoutBuilder can call it
  /// for both small and wide layouts without duplicating code.
  Widget _buildWeatherContent(Weather current, List<ForecastWeather> forecast) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        // 600dp = standard Material Design tablet/wide breakpoint
        final bool isWide = constraints.maxWidth >= 600;

        if (isWide) {
          // ── Wide layout: SearchBar top, Weather + Forecast side-by-side ──
          return Column(
            children: [
              Searchbar(
                onCityNameChanged: _updateCityName,
                fetchWeather: _fetchWeather,
              ),
              Divider(
                color: colors.onSurface,
                height: 1,
                thickness: 1,
                indent: 20,
                endIndent: 20,
              ),
              Expanded(
                child: Row(
                  children: [
                    // Weather card — takes ~40% of width
                    Expanded(
                      flex: 2,
                      child: Center(child: Weatherinfo(weather: current)),
                    ),
                    // Vertical divider between panels
                    VerticalDivider(
                      color: colors.onSurface.withAlpha(80),
                      width: 1,
                      thickness: 1,
                    ),
                    // Forecast chart — takes ~60% of width
                    Expanded(
                      flex: 3,
                      child: Forecastweatherinfo(forecastWeathers: forecast),
                    ),
                  ],
                ),
              ),
            ],
          );
        }

        // ── Small layout: everything stacked vertically ──
        return Column(
          children: [
            Searchbar(
              onCityNameChanged: _updateCityName,
              fetchWeather: _fetchWeather,
            ),
            // onSurface = light in dark mode (content color on surfaces)
            Divider(
              color: colors.onSurface,
              height: 10,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            Weatherinfo(weather: current),
            Divider(
              color: colors.onSurface,
              height: 10,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            // Let the chart fill remaining vertical space
            Expanded(child: Forecastweatherinfo(forecastWeathers: forecast)),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      // ── Dart 3 exhaustive switch over sealed class ──────────────
      // The compiler guarantees EVERY WeatherState subtype is handled.
      // Forget one → compile error. Add a new subtype later → every
      // switch in the codebase must handle it or won't compile.
      //
      // Destructuring syntax `WeatherLoaded(:final current, :final forecast)`
      // extracts fields WITHOUT null checks — the sealed class guarantees
      // they exist when you're in that branch.
      body: switch (_state) {
        // ── Loading ───────────────────────────────────────────────
        // CircularProgressIndicator auto-colors itself from
        // colorScheme.primary — no explicit color needed.
        WeatherLoading() => const Center(child: CircularProgressIndicator()),

        // ── Success: weather data available ───────────────────────
        // `current` and `forecast` are non-nullable here — the sealed
        // class enforces that WeatherLoaded always carries real data.
        WeatherLoaded(:final current, :final forecast) => _buildWeatherContent(
          current,
          forecast,
        ),

        // ── Error: something went wrong ───────────────────────────
        // ElevatedButton auto-colors from colorScheme.primary
        // (background) and onPrimary (text/icon) — no style needed.
        WeatherError(:final message) => Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.cloud_off, size: 64, color: colors.tertiary),
                const SizedBox(height: 16),
                Text(
                  'Unable to load weather',
                  style: TextStyle(color: colors.primary, fontSize: 18),
                ),
                const SizedBox(height: 8),
                // error color auto-filled by ColorScheme.dark — no need to define
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.error),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _fetchWeather,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      },
    );
  }
}
