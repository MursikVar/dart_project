import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceExample extends StatefulWidget {
  const SharedPreferenceExample({super.key});

  @override
  State<SharedPreferenceExample> createState() =>
      _SharedPreferenceExampleState();
}

class _SharedPreferenceExampleState extends State<SharedPreferenceExample> {
  int _numberPref = 0;

  SharedPreferences? _preferences; // через эту переменную будем обращаться к методам установки и чтения
  // которые реализованы в классе SharedPreference

  bool _boolPref = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shared Preference'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                children: [
                  Text('Number Preference'),
                  Text('0'),
                  ElevatedButton(onPressed: () {}, child: Text('Increment')),
                ],
              ),
              TableRow(
                children: [
                  Text('Boolean Preference'),
                  Text('False'),
                  ElevatedButton(onPressed: (){}, child: Text('Toogle')),
                ]
              )
            ],
          ),
          ElevatedButton(onPressed: (){}, child: Text('Reset data'))
        ],
      ),
    );
  }

  // Future<Null> _setNumberPref(){

  // }
}
