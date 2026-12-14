import 'package:flutter/material.dart';
import 'package:test1/state/InheritedWidget/Inherited_widget.dart';
import 'package:test1/state/setState/Vanilla_setState.dart';

class StateMain  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'состояние',
      // home: Vanilla(), 
      home: InheritedWidgetes(),
    );
  }
}