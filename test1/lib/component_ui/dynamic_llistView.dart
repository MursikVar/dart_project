import 'package:flutter/material.dart';

class DynamicLlistview extends StatelessWidget{
 @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          centerTitle: true,
          title: Text('Dynamic ListView', style: TextStyle(fontWeight: FontWeight.bold),),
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
    return _dynamicListView();
  } 
}

Widget _dynamicListView(){
  final List<String> item = List<String>.generate(1000, (i) =>'Item $i' );
  return ListView.builder(
    itemCount: item.length,
    itemBuilder: (context, index) {
      return Card(
        child: ListTile(
          title: Text('${item[index]}'),
          leading: Icon(Icons.access_alarm),
          trailing: Icon(Icons.keyboard_return),

        ),
      );
    } ,
  );
}