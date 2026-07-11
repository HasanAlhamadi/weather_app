import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:weather_app/models/ForecastWeatherModel.dart';

class Forecastweatherinfo extends StatelessWidget {
  final List<ForecastWeather>? forecastWeathers;
  const Forecastweatherinfo({super.key, required this.forecastWeathers});

  //filter the list of forecastWeathers cuz it give for each day eight iterval with 3h duration
  List<ForecastWeather> filterForecastByTime() {
    //the first object coming from the api is today date and the nearest hour
    //e.g now is 19 it gives the first one 18 without the hours before
    int nowHour = forecastWeathers![0].dateTime.hour;
    final filteredData = <ForecastWeather>[];
    for (final forecastWeather in forecastWeathers!) {
      // Check if the forecastWeather object has the nearst hour to now
      if (forecastWeather.dateTime.hour == nowHour) {
        filteredData.add(forecastWeather);
      }
    }
    return filteredData;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Flexible(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: SfCartesianChart(
          title: ChartTitle(
            text: "Forecast Weather",
            textStyle: TextStyle(color: colors.primary),
          ),
          primaryXAxis: CategoryAxis(
            labelStyle: TextStyle(color: colors.secondary),
            title: AxisTitle(
              text: "Days",
              textStyle: TextStyle(color: colors.tertiary),
            ),
          ),
          primaryYAxis: NumericAxis(
            labelStyle: TextStyle(color: colors.tertiary),
            title: AxisTitle(
              text: "Temp °C",
              textStyle: TextStyle(color: colors.secondary),
            ),
          ),
          series: [
            ColumnSeries<ForecastWeather, String>(
              dataSource: filterForecastByTime(),
              xValueMapper: (ForecastWeather forecastWeather, _) =>
                  forecastWeather.formattedDateTime,
              yValueMapper: (ForecastWeather forecastWeather, _) =>
                  forecastWeather.temperature,
              dataLabelSettings: const DataLabelSettings(
                isVisible: true,
                labelAlignment: ChartDataLabelAlignment.middle,
                overflowMode: OverflowMode.hide,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
