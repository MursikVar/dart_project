import 'package:flutter/material.dart';

class Conteiners extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Padding'),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Container(
          decoration: BoxDecoration(
            color: Colors.lightGreen,
            border: Border.all(
              width: 5,
              color: Colors.brown,
              style: BorderStyle.solid,
            ),
          ),
          width: 400,
          height: 100,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(30),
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
