import 'package:flutter/material.dart';
import 'package:weather_mobile/model/weather_forecast_deily.dart';

class TempView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast>? snapshot;
  const TempView({super.key, this.snapshot});

  @override
  Widget build(BuildContext context) {
    var icon = snapshot?.data?.list![0].weather![0].icon;
    var temp = snapshot?.data?.list![0].main?.temp!.toStringAsFixed(0);
    var description = snapshot?.data?.list![0].weather![0].description!.toUpperCase();
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            'https://openweathermap.org/payload/api/media/file/$icon.png',
          ),
          SizedBox(height: 30),
          Column(
            children: [
              Text(
                '$temp C',
                style: TextStyle(
                  fontSize: 54,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$description',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.normal,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
