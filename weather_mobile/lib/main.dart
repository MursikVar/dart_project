import 'package:flutter/material.dart';
import 'package:weather_mobile/screens/weather_foreccast_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WeatherForeccastScreen(),
    );    
  }
}