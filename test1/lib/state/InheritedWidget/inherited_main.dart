import 'package:flutter/material.dart';
import 'package:test1/state/InheritedWidget/Inherited_widget.dart';

class InheritedMain extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'состояние',
      home: InheritedWidgetes(),
    );
  }
}