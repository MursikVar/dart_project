import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Adding Assset',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
              fontSize: 25,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.amber[300],
        ),
        body: Center(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image(image: AssetImage('assets/images/bg.jpg')),
              Image.asset('assets/icons/icon.png'),
              IconButton(
                onPressed: null,
                icon: Icon(Icons.add, color: Colors.blue, size: 60,),
                color: Colors.red,
              ),
              IconButton(onPressed: null, icon: Icon(Icons.remove))
            ],
          ),
        ),
      ),
    );
  }
}
