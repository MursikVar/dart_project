import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:practic/config.dart';
import 'package:practic/forecast.dart';
import 'package:practic/weather_api_exeption.dart';

class WeatherApiClientWeek {
  //https://api.weatherapi.com/v1/forecast.json?key=16ee6b6a149b480895863108250307&q=London&days=7&aqi=no&alerts=no
  Future<List<Forecast>> getWeeklyForecast(String cityName) async {
    final url =
        '${Config().baseUrl}/${Config().forecastUrl}?key=${Config().apiKey}&q=$cityName&days=7';
    print(url);

    final responce = await http.get(Uri.parse(url));

    if (responce.statusCode != 200) {
      print('Request failed with status ${responce.statusCode}');
      throw WheaterApiExeption('Error getting weather for $cityName');
    }

    final jsonResponce = jsonDecode(responce.body);
    final forecastLists = List<Map<String, dynamic>>.from(
        jsonResponce['forecast']['forecastday']);

    if (jsonResponce.isEmpty) {
      throw WheaterApiExeption('Forecast data for $cityName not found');
    }

    return forecastLists
        .map((forecastData) => Forecast.fromJson(forecastData))
        .toList();
  }
}
