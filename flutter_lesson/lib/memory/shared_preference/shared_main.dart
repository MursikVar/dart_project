import 'package:flutter/material.dart';
import 'package:flutter_lesson/memory/shared_preference/shared_preference_example.dart';

class SharedMain extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SharedPreferenceExample(),
    );
  }
}