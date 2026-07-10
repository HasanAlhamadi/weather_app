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
    return Flexible(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: SfCartesianChart(
          title: const ChartTitle(
            text: "Forecast Weather",
            textStyle: TextStyle(color: Color.fromARGB(255, 0, 209, 245)),
          ),
          primaryXAxis: const CategoryAxis(
            labelStyle: TextStyle(color: Color.fromARGB(255, 197, 255, 240)),
            title: AxisTitle(
              text: "Days",
              textStyle: TextStyle(color: Color.fromARGB(255, 255, 242, 197)),
            ),
          ),
          primaryYAxis: const NumericAxis(
            labelStyle: TextStyle(color: Color.fromARGB(255, 255, 242, 197)),
            title: AxisTitle(
              text: "Temp °C",
              textStyle: TextStyle(color: Color.fromARGB(255, 197, 255, 240)),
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
