import 'package:flutter/material.dart';

class EasyDataTransfer extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: FirstHome(),
    );
  }
}

class FirstHome extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('FirstHome'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Person person = Person(name: 'ASCV', age: 12);
          Route route = MaterialPageRoute(builder: (context) => SecondHome(person: person));
          Navigator.push(context, route);
        }, child: Text('Move next page')),
      ),
    );
  }
}

class SecondHome extends StatelessWidget{
  final Person person;
  SecondHome({required this.person});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${person.name} - ${person.age}'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Move main page')),
      ),
    );
  }
}

class Person{
  final String? name;
  final int? age;
  Person({this.name, this.age});

}