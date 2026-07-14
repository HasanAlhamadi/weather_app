# 🌤️ Weather App

> A cross-platform Flutter weather application that delivers real-time weather data, 5-day forecasts, and location-aware search — built with modern Dart 3 patterns and Material Design 3 theming.

<p align="center">
  <img src="assets/images/icon-01.jpg" alt="Weather App" width="120"/>
</p>

---

## 📖 Table of Contents

- [Motivation](#-motivation)
- [Key Features](#-key-features)
- [Screenshots](#-screenshots)
- [Tech Stack](#-tech-stack)
- [Architecture](#-architecture)
- [Folder Structure](#-folder-structure)
- [Installation](#-installation)
- [Challenges Faced](#-challenges-faced)
- [What I Learned](#-what-i-learned)
- [Future Improvements](#-future-improvements)

---

## 💡 Motivation

I built this app to move beyond Flutter tutorials and apply **real-world patterns** in a hands-on project. My goals were:

- Understand how to structure a Flutter app beyond a single file
- Learn Dart 3's `sealed class` pattern matching for UI state
- Work with external APIs (OpenWeatherMap) and device sensors (GPS)
- Implement Material Design 3's color token system
- Build a responsive layout that works on phones and tablets
- Practice clean architecture without overengineering

---

## ✨ Key Features

| Feature                   | Description                                                          |
| ------------------------- | -------------------------------------------------------------------- |
| 🌍 **GPS Auto-Detect**    | Automatically fetches weather for your current location              |
| 🔍 **City Search**        | Search any city worldwide by name                                    |
| 📊 **5-Day Forecast**     | Interactive bar chart showing temperature trends (Syncfusion)        |
| 🎬 **Weather Animations** | Lottie animations for sunny, cloudy, and rainy conditions            |
| 🌓 **Dark Theme**         | Material Design 3 dark theme with custom color tokens                |
| 📱 **Responsive**         | Adapts layout for phones (stacked) and tablets (side-by-side)        |
| 🛡️ **Error Resilience**   | Graceful error states with retry — no crashes on GPS/network failure |
| 🔐 **Environment Config** | API keys managed via `.env` (flutter_dotenv), never committed        |

---

## 📸 Screenshots

<p align="center">
  <img src="screenshots/mockup.png" alt="Weather App Mockup" width="800"/>
</p>

**States handled:**

- ⏳ Loading spinner
- ✅ Weather data (current + forecast)
- ❌ Error with retry button (GPS off, no internet, invalid city)

---

## 🛠️ Tech Stack

| Category             | Technology                                                                  |
| -------------------- | --------------------------------------------------------------------------- |
| **Framework**        | Flutter 3.32.4 (Dart 3.8.1)                                                 |
| **State Management** | `setState` + Dart 3 `sealed class`                                          |
| **HTTP**             | `http` package                                                              |
| **Location**         | `geolocator`                                                                |
| **Charts**           | `syncfusion_flutter_charts`                                                 |
| **Animations**       | `lottie`                                                                    |
| **Config**           | `flutter_dotenv`                                                            |
| **Date Formatting**  | `intl`                                                                      |
| **API**              | [OpenWeatherMap](https://openweathermap.org/api) (Current + 5-day Forecast) |

---

## 🏗️ Architecture

This project follows a **feature-based layered architecture** — simple enough for learning, structured enough for growth.

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│  pages/         widgets/            │
│  HomePage       WeatherInfo         │
│                 ForecastWeatherInfo │
│                 SearchBar           │
│                 AppDialog           │
├─────────────────────────────────────┤
│          State Layer                │
│  state/                             │
│  WeatherState (sealed class)        │
├─────────────────────────────────────┤
│          Domain / Models            │
│  models/                            │
│  Weather  ForecastWeather           │
├─────────────────────────────────────┤
│           Data Layer                │
│  services/                          │
│  WeatherService  LocationService    │
├─────────────────────────────────────┤
│           Config                    │
│  .env (flutter_dotenv)              │
└─────────────────────────────────────┘
```

**Data Flow:**

1. `flutter_dotenv` loads `.env` at startup
2. `WeatherService` reads API key from `dotenv.get()`
3. `HomePage` calls `WeatherService` / `LocationService`
4. Services return immutable `Weather` / `ForecastWeather` models
5. `WeatherState` sealed class drives the UI (loading → loaded → error)
6. Widgets render based on exhaustive `switch` over the state

**Key pattern — Dart 3 Sealed Class State:**

```dart
sealed class WeatherState {}
class WeatherLoading extends WeatherState {}
class WeatherLoaded extends WeatherState {
  final Weather current;
  final List<ForecastWeather> forecast;
}
class WeatherError extends WeatherState {
  final String message;
}
```

The `switch` in `build()` is **compiler-enforced exhaustive** — add a new state, and every switch in the codebase must handle it or won't compile.

---

## 📁 Folder Structure

```
weather_app/
├── .env                          # API keys (gitignored)
├── .gitignore
├── pubspec.yaml
│
├── lib/
│   ├── main.dart                 # Entry point + dotenv.load() + ThemeData
│   ├── models/
│   │   ├── weather.dart          # Immutable Weather model
│   │   └── forecast_weather.dart # Immutable ForecastWeather model
│   ├── state/
│   │   └── weather_state.dart    # Sealed class: Loading | Loaded | Error
│   ├── services/
│   │   ├── weather_service.dart  # OpenWeatherMap API client
│   │   └── location_service.dart # GPS via geolocator
│   ├── pages/
│   │   └── home_page.dart        # Main screen + LayoutBuilder responsiveness
│   └── widgets/
│       ├── weather_info.dart     # Current weather card with Lottie
│       ├── forecast_chart.dart   # Syncfusion bar chart
│       ├── search_bar.dart       # City search input (StatefulWidget)
│       └── app_dialog.dart       # Reusable themed error dialog
│
├── assets/
│   ├── animation/                # Lottie JSON (sunny, cloudy, rainy)
│   ├── fonts/
│   └── images/
│
└── test/
    └── widget_test.dart
```

---

## 🚀 Installation

### Prerequisites

- Flutter SDK 3.32.4
- Android Studio / Xcode (for emulators)
- An [OpenWeatherMap](https://openweathermap.org/api) API key (free tier)

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/HasanAlhamadi/weather_app.git
cd weather_app

# 2. Install dependencies
flutter pub get

# 3. Create environment file
echo "OWM_API_KEY=your_api_key_here" > .env
echo "OWM_BASE_URL=https://api.openweathermap.org/data/2.5" >> .env

# 4. Run the app
flutter run
```

> ⚠️ The `.env` file is gitignored. Never commit API keys to version control.

---

## 🧗 Challenges Faced

### 1. GPS Error → Infinite Loading Spinner

**Problem:** When GPS was disabled, the API call threw an exception, but `_isLoading` was never set to `false`. The spinner kept spinning forever with no way to recover.

**Solution:** Moved from scattered boolean flags (`_isLoading`, `_weather`, `_forecastWeathers`) to a single `sealed class WeatherState`. Now every state transition is explicit, and the compiler enforces all states are handled in the UI.

### 2. Dark-on-Dark Color Scheme

**Problem:** After switching to `ColorScheme.dark()`, search field text and dividers turned invisible — `colors.surface` is a dark background color, not a content color.

**Solution:** Learned the Material Design 3 token system — `surface` = background, `onSurface` = content on that background. Switched all text/icons/borders from `colors.surface` to `colors.onSurface`.

### 3. Null-Safety Crash on Error State

**Problem:** `Weatherinfo(weather: _weather!)` crashed with `Null check operator used on a null value` when GPS was off — the loading check passed but `_weather` was still null.

**Solution:** With the sealed class approach, `WeatherLoaded` carries non-nullable fields extracted via pattern destructuring. The `_weather!` force-unwrap is completely eliminated.

### 4. SearchBar Memory Leak

**Problem:** `TextEditingController` was created in a `StatelessWidget` and never disposed — a classic Flutter memory leak.

**Solution:** Converted `Searchbar` to `StatefulWidget` with proper `dispose()` calling `_cityNameController.dispose()`.

---

## 📚 What I Learned

| Concept                      | Application                                                                                              |
| ---------------------------- | -------------------------------------------------------------------------------------------------------- |
| **Dart 3 Sealed Classes**    | Modeled UI state as `WeatherLoading` / `WeatherLoaded` / `WeatherError` with exhaustive pattern matching |
| **Pattern Destructuring**    | `WeatherLoaded(:final current, :final forecast)` extracts fields without null checks                     |
| **Material Design 3 Tokens** | `ColorScheme.dark()` auto-fills ~30 properties; widgets auto-derive colors                               |
| **LayoutBuilder**            | Responsive layout at 600dp breakpoint — stacked on phones, side-by-side on tablets                       |
| **Environment Config**       | `flutter_dotenv` loads `.env` before `runApp`; `.gitignore` prevents key leaks                           |
| **Widget Lifecycle**         | `TextEditingController` belongs in `State`, disposed in `dispose()`                                      |
| **Immutable Models**         | `final` fields + `const` constructors prevent accidental mutation of API data                            |
| **Error as State**           | Errors are not popups — they're first-class UI states with retry actions                                 |
| **DRY Services**             | Extracted duplicate URL-building into a single `_buildUrl()` method                                      |

---

<p align="center">
  <sub>Built with ☕ and Flutter by <a href="https://github.com/HasanAlhamadi">Hasan Al-Hamadi</a></sub>
</p>
