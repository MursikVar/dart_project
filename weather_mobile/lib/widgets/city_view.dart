import 'package:flutter/material.dart';
import 'package:weather_mobile/model/weather_forecast_deily.dart';
import 'package:weather_mobile/utilitis/forecast_util.dart';

class CityView extends StatelessWidget {
  const CityView({super.key, this.snapshot});

  final AsyncSnapshot<WeatherForecast>? snapshot;

  @override
  Widget build(BuildContext context) {
    var forecastList = snapshot?.data?.list![0].dt;
    var city = snapshot?.data?.city?.name;
    var country = snapshot?.data?.city?.country;
    final forecastDate = Util.getFormattedDate(DateTime.fromMillisecondsSinceEpoch(forecastList!*1000));
    return Container(
      child: Column(
        children: [
          Text(
            '$city, $country',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28,
              color: Colors.black87,
            ),
          ),
          Text(forecastDate),
        ],
      ),
    );
  }
}
