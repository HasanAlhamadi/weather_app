import 'package:intl/intl.dart';

class ForecastWeather {
  final double temperature;
  final String mainCondition;
  final DateTime dateTime;

  String get formattedDateTime {
    // EEE for Wednesday, Wed, etc.
    final DateFormat dayFormat = DateFormat('EEE');
    // h for 12-hour format, mm for minutes, a for AM/PM
    // final DateFormat timeFormat = DateFormat('h:mm a');

    final String day = dayFormat.format(dateTime.toLocal());
    // final String time = timeFormat.format(dateTime.toLocal());

    return day;
  }

  const ForecastWeather({
    required this.dateTime,
    required this.temperature,
    required this.mainCondition,
  });
}
