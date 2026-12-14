import 'dart:convert';

import 'package:practic/config.dart';
import 'package:practic/weather.dart';

import 'package:http/http.dart' as http;
import 'package:practic/weather_api_exeption.dart';

class WeatherApiClient {
  Future<Weather> getCurrnetWeather(String cityName) async{
    final url = '${Config().baseUrl}/${Config().currentUrl}?key=${Config().apiKey}&q=$cityName';
    print(url);

    final responce = await http.get(Uri.parse(url));

    if(responce.statusCode != 200){
      print('Request failed with status ${responce.statusCode}');
      throw WheaterApiExeption('Error getting weather for $cityName');
    }

    final Map<String, dynamic> jsonResponce = Map.castFrom(jsonDecode(responce.body));

    if(jsonResponce.isEmpty){
      throw WheaterApiExeption('Wheater data for $cityName not found');
    }

    return Weather.fromJson(jsonResponce);
  }
}