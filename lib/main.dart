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

      // ── Material Design 3 Color Token System ─────────────────────
      // ColorScheme.dark() auto-fills ~30 properties with sensible dark
      // defaults. We only override the 3 brand colors below — everything
      // else (surface, error, onPrimary, outline, etc.) inherits from
      // Material's built-in dark palette.
      //
      // Widgets auto-derive their colors from this scheme:
      //   ElevatedButton      → background = primary, text = onPrimary
      //   FloatingActionButton → primaryContainer / onPrimaryContainer
      //   CircularProgressIndicator → primary
      //   Switch / Checkbox    → primary
      //   TextField cursor     → primary
      //
      // Change a color HERE and the entire app updates. No per-widget
      // styling needed — that's the "token" system.
      theme: ThemeData(
        brightness: Brightness.dark,

        // Scaffold background: semi-transparent dark gray
        scaffoldBackgroundColor: const Color.fromARGB(173, 71, 70, 70),

        colorScheme: const ColorScheme.dark(
          // Cyan — used by buttons, spinners, city name text, chart title
          primary: Color.fromARGB(255, 0, 209, 245),

          // Mint — used by temperature text, chart Y-axis labels
          secondary: Color.fromARGB(255, 197, 255, 240),

          // Gold — used by condition text, chart X-axis labels, error icons
          tertiary: Color.fromARGB(255, 255, 242, 197),

          // NOT set (auto-filled by ColorScheme.dark):
          //   surface     → dark card color (dividers, text field text)
          //   onPrimary   → text color on primary backgrounds
          //   error       → red tint for error messages
          //   outline     → border color
          //   ...and ~25 more
        ),
      ),
      home: const HomePage(),
    );
  }
}
