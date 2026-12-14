import 'package:first_home_work/homework4/animate_conteinet.dart';
import 'package:first_home_work/homework4/switch_control.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:provider/provider.dart';

class StateHomework extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: ChangeProvider())
        ],
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title:  _AppBarProvider(),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimateConteinet(),
                SwitchControl(),
              ],
            ),
          ),
        ),
      )
    );
  }
}

class _AppBarProvider extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  ChangeProvider state = Provider.of<ChangeProvider>(context);
    return Text(
      'HomeWork Provider',
      style: TextStyle(
        color: state.textColor
      ),
    );
  }
}
