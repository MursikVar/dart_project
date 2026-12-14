import 'package:flutter/material.dart';
import 'package:weather_mobile/model/weather_forecast_deily.dart';
import 'package:weather_mobile/utilitis/forecast_util.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DetailView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast>? snapshot;
  const DetailView({super.key, this.snapshot});

  @override
  Widget build(BuildContext context) {
    final int? pressure = snapshot?.data?.list![0].main!.pressure;
    final int? himidity = snapshot?.data?.list![0].main!.humidity;
    final int? wind = snapshot?.data?.list![0].wind!.speed?.round();
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max,
        children: [
          Util.getItem(FontAwesomeIcons.thermometer, pressure, 'hh Mg'), 
          Util.getItem(FontAwesomeIcons.cloudRain, himidity, '%'),
          Util.getItem(FontAwesomeIcons.wind, wind, 'm/s'),
        ],
      ),
    );
  }
}
