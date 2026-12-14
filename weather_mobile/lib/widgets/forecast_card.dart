import 'package:flutter/material.dart';
import 'package:weather_mobile/utilitis/forecast_util.dart';

Widget forecastCard(AsyncSnapshot? snapshot, int index) {
  var forecastList = snapshot?.data?.list![index].dt;
  DateTime date = DateTime.fromMillisecondsSinceEpoch(forecastList! * 1000);
  String fullDate = Util.getFormattedDate(date);
  String dayOfWeek = fullDate.split(',')[0];
  int? minTemp = snapshot?.data?.list![index].main?.tempMin?.round();
  var icon = snapshot?.data?.list![index].weather![0].icon;
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            dayOfWeek,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      '$minTemp C',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Image.network('https://openweathermap.org/payload/api/media/file/$icon.png', scale: 2,),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
