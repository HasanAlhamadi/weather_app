import 'package:weather_app/models/ForecastWeatherModel.dart';
import 'package:weather_app/models/WeatherModel.dart';

/// Represents every possible UI state for the weather screen.
///
/// Using a [sealed] class means the Dart compiler enforces that every
/// switch over [WeatherState] handles ALL subtypes. If you add a new
/// state later (e.g. `WeatherNoPermission`), the compiler will refuse
/// to compile until you handle it everywhere.
sealed class WeatherState {
  const WeatherState();
}

/// Initial state — app is fetching data.
class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

/// Success — weather data is available.
class WeatherLoaded extends WeatherState {
  final Weather current;
  final List<ForecastWeather> forecast;

  const WeatherLoaded({required this.current, required this.forecast});
}

/// Something went wrong — [message] describes the error.
class WeatherError extends WeatherState {
  final String message;

  const WeatherError(this.message);
}
