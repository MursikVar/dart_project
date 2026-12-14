import 'package:flutter/material.dart';

class Person { 
  final String name;
  final int age;
  Person({required this.name, required this.age});
}

class Ongenerateroute extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstHome(),
      onGenerateRoute: (settings) {
        switch(settings.name){
          case '/':
            return MaterialPageRoute(builder: (context) => FirstHome());
          case '/secondPage':
            Person person = settings.arguments as Person ;
            return MaterialPageRoute(builder: (context) => SecondHome(person: person));
        }
      },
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
        child: ElevatedButton(
          onPressed: () {
            Person person = Person(name: 'ASCV', age: 15);
            Navigator.pushNamed(
              context,
              '/secondPage',
              arguments: person, // Передаем объект правильно
            );
          },
          child: Text('Move next page')
        ),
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
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Move main page')
        ),
      ),
    );
  }
}