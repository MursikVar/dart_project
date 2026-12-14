import 'package:flutter/material.dart';
import 'package:weather_mobile/model/weather_forecast_deily.dart';
import 'package:weather_mobile/widgets/forecast_card.dart';

class BottomListView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast>? snapshot;
  const BottomListView({super.key, this.snapshot});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '7-day Weather Forecast'.toUpperCase(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontSize: 20,
          ),
        ),
        Container(
          height: 140,
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => SizedBox(width: 8,), 
            separatorBuilder: (context, index) => Container(
              width: MediaQuery.of(context).size.width / 2.7,
              color: Colors.black45,
              height: 160,
              child: forecastCard(snapshot, index),
            ), 
            itemCount: snapshot!.data!.list!.length
          ),
        ),
      ],
    );
  }
}
