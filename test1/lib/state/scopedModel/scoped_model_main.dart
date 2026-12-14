import 'package:flutter/material.dart';
import 'package:test1/state/scopedModel/scoped_model_app.dart';


class ScopedModelMain extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'состояние',
      home: ScopedModelApp(),
    );
  }
}