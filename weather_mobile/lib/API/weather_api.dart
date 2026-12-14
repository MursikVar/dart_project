import 'dart:convert' show json;
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:weather_mobile/model/weather_forecast_deily.dart';
import 'package:weather_mobile/utilitis/constants.dart';

class WeatherApi {
  Future<WeatherForecast> fetchWeatherForecastWithCity({required String cityName}) async{
    var queryParamtrs = {
      'q' : cityName,
      'appid' : Constants.WEATHER_APP_ID,
      'units' : 'metric',
    };

    var url = Uri.https(Constants.WEATHER_BASE_URL_DOMEN, Constants.WEATHER_FORECAST_PATH, queryParamtrs);

    log('resault : ${url.toString()}');

    var response = await http.get(url);

    if(response.statusCode == 200){
      return WeatherForecast.fromJson(json.decode(response.body));
    }
    else{
      throw Exception('Error');
    }
  }
}