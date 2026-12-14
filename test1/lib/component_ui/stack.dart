import 'package:flutter/material.dart';

class Stack1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Stack', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.airplay, color: Colors.red, size: 200),
            Positioned(
              top: 60,
              left: 45,
              child: Text('TV', style: TextStyle(fontSize: 20))
            ),
          ],
        ),
      ),
    );
  }
}
