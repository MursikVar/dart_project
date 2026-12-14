import 'package:flutter/material.dart';

class NameNavigation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Name Navigator'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: HomePage(),
      ),
      routes: {
        '/page2': (context) => Page2(),
      },
      initialRoute: '/page2',
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(onPressed: () {
        Navigator.pushNamed(context, '/page2');
      }, child: Text('Move next page')),
    );
  }
}

class Page2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second page'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: ElevatedButton(onPressed: () {
          Navigator.pop(context);
        }, child: Text('Move main page')),
      ),
    );
  }
}
