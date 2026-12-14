import 'package:flutter/material.dart';

class Expended extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Expended',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.blueGrey,
          centerTitle: true,
        ),
        body: Row(
          children: [
            Expanded(
              flex: 2,
              child: Image.network(
                'https://i.pinimg.com/736x/0a/a1/94/0aa194b956e35f2a53a8dcf4e6d1bb25.jpg',
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.red,
                child: Text('1', style: TextStyle(fontWeight: FontWeight.bold)),
                padding: EdgeInsets.all(30),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                color: Colors.green,
                child: Text('2', style: TextStyle(fontWeight: FontWeight.bold)),
                padding: EdgeInsets.all(30),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.blue,
                child: Text('3', style: TextStyle(fontWeight: FontWeight.bold)),
                padding: EdgeInsets.all(30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
