import 'package:flutter/material.dart';
import 'package:weather_mobile/API/weather_api.dart';
import 'package:weather_mobile/model/weather_forecast_deily.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:weather_mobile/screens/city_screen.dart';
import 'package:weather_mobile/widgets/bottom_list_view.dart';
import 'package:weather_mobile/widgets/city_view.dart';
import 'package:weather_mobile/widgets/detail_view.dart';
import 'package:weather_mobile/widgets/temp_view.dart';

class WeatherForeccastScreen extends StatefulWidget {
  const WeatherForeccastScreen({super.key});

  @override
  State<WeatherForeccastScreen> createState() => _WeatherForeccastScreenState();
}

class _WeatherForeccastScreenState extends State<WeatherForeccastScreen> {
  Future<WeatherForecast>? forecastObject;
  String _cityName = 'London';
  //  late String _cityName;

  @override
  void initState() {
    super.initState();
    forecastObject = WeatherApi().fetchWeatherForecastWithCity(
      cityName: _cityName,
    );

    forecastObject!.then((weather) {
      print(weather.list?[0].weather?[0].main);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text('WeatherForecast'),
        centerTitle: true,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.my_location)),
        actions: [
          IconButton(onPressed: () async {
            var tappedName = await Navigator.push(context, MaterialPageRoute(builder: (context){
              return CityScreen();
            }));
            if(tappedName != null){
              _cityName = tappedName;
              forecastObject = WeatherApi().fetchWeatherForecastWithCity(cityName: _cityName);
            }
          }, icon: Icon(Icons.location_city)),
        ],
      ),
      body: ListView(
        children: [
          Container(
            child: FutureBuilder(future: forecastObject, builder: (context, snapchot)
            {
              if(snapchot.hasData){
                return Column(
                  children: [
                    SizedBox(height: 50,),
                    CityView(snapshot: snapchot,),
                    SizedBox(height: 10,),
                    TempView(snapshot: snapchot,),
                    SizedBox(height: 10,),
                    DetailView(snapshot: snapchot,),
                    SizedBox(height: 10,),
                    BottomListView(snapshot: snapchot,)
                  ],
                );
              }
              else
              {
                return SpinKitFadingCircle(
                  size: 100,
                  color: Colors.blue,
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}
