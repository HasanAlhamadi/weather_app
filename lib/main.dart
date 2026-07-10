import 'package:flutter/material.dart';

import 'pages/HomePage.dart';

void main() {
  runApp(const WeatherApi());
}

class WeatherApi extends StatelessWidget {
  const WeatherApi({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}
