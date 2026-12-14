
import 'dart:io';

import 'package:practic/weather_api_client.dart';
import 'package:practic/weather_api_client_week.dart';
import 'package:practic/weather_api_exeption.dart';

void main(List<String> arguments) async {
  if(arguments.length != 1){ //Проверяем, передается ли название города в аргумент, если нет, то выводим ошибку
    print('Syntax erroe: dart bin/main.dart <city>');
    return;
  }

  final cityName = arguments.first;
  // print(cityName);

  final weatherApiClient = WeatherApiClient();
  final weatherApiClientFirecast = WeatherApiClientWeek();

  //Получение текущей погоды
  try{
    final currentWeather = await weatherApiClient.getCurrnetWeather(cityName);
    print('Current Weather for $cityName');
    print(currentWeather);
    print('------------------\n');
  } on WheaterApiExeption catch(error){
    print('Erorr: ${error.message}');
  } on SocketException catch(_){
    print('Could not fetch current weather data. Check your internet connection!');
  } catch (e){
    print(e);
  }

  //Получение погоды на неделю
  try{
    final weeklyForecast = await weatherApiClientFirecast.getWeeklyForecast(cityName);
    print('Weekly forecast for $cityName');
    weeklyForecast.forEach((element) {
      print(element);
      print('-------------');
    });
  } on WheaterApiExeption catch(error){
    print('Erorr: ${error.message}');
  } on SocketException catch(_){
    print('Could not fetch current weather data. Check your internet connection!');
  } catch (e){
    print(e);
  }
}
