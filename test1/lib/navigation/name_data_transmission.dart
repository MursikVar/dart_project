import 'package:flutter/material.dart';

class Person { // Перенес класс выше, чтобы он был доступен всем виджетам
  final String name;
  final int age;
  Person({required this.name, required this.age});
}

class NameDataTransmission extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstHome(),
      routes: {
        '/firstPage': (context) => FirstHome(),
        '/secondPage': (context) => SecondHome(),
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
  @override
  Widget build(BuildContext context) {
    // Получаем аргументы правильно и безопасно
    final Person person = ModalRoute.of(context)!.settings.arguments as Person;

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