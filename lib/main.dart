import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'pages/HomePage.dart';

Future<void> main() async {
  await dotenv.load();
  runApp(const WeatherApi());
}

class WeatherApi extends StatelessWidget {
  const WeatherApi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color.fromARGB(173, 71, 70, 70),
        colorScheme: const ColorScheme.dark(
          primary: Color.fromARGB(255, 0, 209, 245),
          secondary: Color.fromARGB(255, 197, 255, 240),
          tertiary: Color.fromARGB(255, 255, 242, 197),
        ),
      ),
      home: const HomePage(),
    );
  }
}
