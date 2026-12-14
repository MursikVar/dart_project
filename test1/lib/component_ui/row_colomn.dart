import 'package:flutter/material.dart';

class rowAndColomn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Row and Colomn',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Container(
          decoration: BoxDecoration(color: Colors.blueGrey),
          // child: Column(
          //   children: [
          //     Icon(Icons.adjust, size: 50, color: Colors.red, ),
          //     Icon(Icons.adjust, size: 50, color: Colors.green, ),
          //     Icon(Icons.adjust, size: 50, color: Colors.blue, ),
          //     Icon(Icons.adjust, size: 50, color: Colors.black, ),
          //     Icon(Icons.adjust, size: 50, color: Colors.white, ),
          //   ],
          // ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.adjust, size: 50, color: Colors.red, ),
              Icon(Icons.adjust, size: 50, color: Colors.green, ),
              Icon(Icons.adjust, size: 50, color: Colors.blue, ),
              Icon(Icons.adjust, size: 50, color: Colors.black, ),
              Icon(Icons.adjust, size: 50, color: Colors.white, ),
            ],
          ),
        ),
      ),
    );
  }
}
