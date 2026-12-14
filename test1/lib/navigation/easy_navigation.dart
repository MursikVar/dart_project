import 'package:flutter/material.dart';

class EasyNavigation extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Easy Navigation'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        child: Text('Move to page 2'),
        onPressed: (){
          Route route = MaterialPageRoute(builder: (context)=> Page2());
          Navigator.push(context, route);
        },
      ),
    );
  }
}

class Page2 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page 2'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context);
          },
          child: Text('Move main page')),
      ),
    );
  }
}