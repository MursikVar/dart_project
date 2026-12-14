import 'package:flutter/material.dart';
import 'package:test1/navigation/OnGenerateRoute/first_screen.dart';

class Ongenerateroute2  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Return pass data',
      home: FirstScreen(),
    );
  }
}