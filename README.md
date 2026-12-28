# Aether

A Flutter weather app with a glassmorphism design that shows the weather for your current location.

## Screenshots

| Home | Today | Forecast | Locations |
|---|---|---|---|
| ![Home](screenshots/screenshot-1.png) | ![Today](screenshots/screenshot-2.png) | ![Forecast](screenshots/screenshot-3.png) | ![Locations](screenshots/screenshot-4.png) |

## Day and Night Backgrounds

The animated background changes automatically based on the time on your phone: separate scenes for morning and afternoon, and a night sky from 6 PM to 6 AM.

| Day | Night |
|---|---|
| <img src="screenshots/screenshot-1.png" alt="Afternoon background" width="260"> | <img src="screenshots/night.gif" alt="Animated night background" width="260"> |

## Features

- Current conditions and hourly forecast for your location
- Comfort index, humidity, wind, sunrise, sunset and pressure
- 7-day forecast with the warmest day, outlook and tonight’s weather
- City search

## Getting Started

1. Get a free API key from [OpenWeatherMap](https://openweathermap.org/api).
2. Install the packages: `flutter pub get`
3. Run the app with your key:

   ```
   flutter run --dart-define=OWM_API_KEY=your_key_here
   ```

   In Android Studio, add the `--dart-define` part to **Run > Edit Configurations > Additional run args**.

Never commit your API key.
