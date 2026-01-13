import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Replace 'weather_app' with your actual project name if different
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    // Realistic Manila sample from OpenWeatherMap API
    const String manilaJsonSample = '''
    {
      "coord": { "lon": 120.9822, "lat": 14.6042 },
      "weather": [
        {
          "id": 803,
          "main": "Clouds",
          "description": "broken clouds",
          "icon": "04d"
        }
      ],
      "base": "stations",
      "main": {
        "temp": 30.5,
        "feels_like": 34.2,
        "temp_min": 29.0,
        "temp_max": 32.0,
        "pressure": 1011,
        "humidity": 70
      },
      "visibility": 10000,
      "wind": {
        "speed": 4.1,
        "deg": 80
      },
      "clouds": {
        "all": 75
      },
      "dt": 1705121400,
      "sys": {
        "type": 1,
        "id": 7905,
        "country": "PH",
        "sunrise": 1705098200,
        "sunset": 1705139200
      },
      "timezone": 28800,
      "id": 1701668,
      "name": "Manila",
      "cod": 200
    }
    ''';

    test('fromJson should correctly parse Manila API data', () {
      // 1. Arrange
      final Map<String, dynamic> jsonMap = json.decode(manilaJsonSample);

      // 2. Act
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert
      expect(weather.city, 'Manila');
      expect(weather.temperature, 30.5);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 70);
      expect(weather.windSpeed, 4.1);
    });

    test('fromJson should handle missing optional values using defaults', () {
      // Testing the null safety/default logic in your model
      final Map<String, dynamic> minimalJson = {
        "name": "Manila",
        "main": {"temp": 28, "humidity": 80},
        "weather": [
          {"main": "Rain"}
        ],
        "wind": {"speed": 2.5}
      };

      final weather = Weather.fromJson(minimalJson);

      expect(weather.city, 'Manila');
      expect(weather.temperature, 28.0);
      expect(weather.description, 'Rain');
      expect(weather.humidity, 80);
      expect(weather.windSpeed, 2.5);
    });

    test('fromJson should return "Unknown" for missing city and description', () {
      final Map<String, dynamic> emptyJson = {
        "main": {"temp": 0, "humidity": 0},
        "weather": [{}], // Empty weather object
        "wind": {"speed": 0}
      };

      final weather = Weather.fromJson(emptyJson);

      expect(weather.city, 'Unknown');
      expect(weather.description, 'Unknown');
    });
  });
}