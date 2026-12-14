import 'package:flutter/material.dart';

class HomeWork extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AddRemoveApp();
  }
}

class _AddRemoveApp extends State<HomeWork> {
  int _count = 50;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'My First HomeWork :)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Row(
            children: [
              IconButton(
                onPressed: _addCount,
                icon: Icon(Icons.add, color: Colors.black, size: 35),
              ),
              Text(
                '$_count',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                  fontSize: 30,
                ),
              ),
              IconButton(
                onPressed: _removeCount,
                icon: Icon(Icons.remove, color: Colors.black, size: 35),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addCount() {
    setState(() {
      _count++;
    });
  }

  void _removeCount() {
    setState(() {
      _count--;
    });
  }
}
