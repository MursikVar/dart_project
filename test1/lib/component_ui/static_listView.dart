import 'package:flutter/material.dart';

class StaticListview extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          centerTitle: true,
          title: Text('Statick ListView', style: TextStyle(fontWeight: FontWeight.bold),),
        ),
        body: BodyListView(),
      ),
    );
  }
}

class BodyListView extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return _statickListView();
  }
}

Widget _statickListView(){
  return ListView(
    // scrollDirection: Axis.horizontal, //горизонтальный скрол
    // itemExtent:300, //устанавливаем значение ширины или высоты каждого дочернего элемента
    children: [
      ListTile(
        title: Text('Sun'),
        subtitle: Text('Today Clear'),
        leading: Icon(Icons.wb_sunny), // вывод иконки слева
        trailing: Icon(Icons.keyboard_arrow_right), // вывод иконки справа
      ),
      ListTile(
        title: Text('Cloudy'),
        subtitle: Text('Today Cloudy'),
        leading: Icon(Icons.wb_cloudy),
        trailing: Icon(Icons.keyboard_arrow_right),
      ),
      ListTile(
        title: Text('Snow'),
        subtitle: Text('Today Snow'),
        leading: Icon(Icons.ac_unit),
        trailing: Icon(Icons.keyboard_arrow_right),
      ),
    ],
  );
}