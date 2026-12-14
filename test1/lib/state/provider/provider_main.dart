import 'package:flutter/material.dart';
import 'package:test1/state/provider/proovider_my_app.dart';


class ProviderMain extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'состояние',
      home: DefaultTabController(
        length: 3, 
        child: MyPage()
      ),
    );
  }
}