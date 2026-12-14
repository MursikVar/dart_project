import 'package:flutter/material.dart';

class Aligns extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Padding'),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Align(
          // alignment: Alignment.topCenter,
          alignment: Alignment.center,
          child: Text(
            'Hello Flutter',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
              fontSize: 35,
            ),
          ),
        ),
      ),
    );
  }
}
