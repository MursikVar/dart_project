import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:provider/provider.dart';

class SwitchControl extends StatefulWidget {
  const SwitchControl({super.key});

  @override
  State<SwitchControl> createState() => _SwitchControlState();
}

class _SwitchControlState extends State<SwitchControl> {
  @override
  Widget build(BuildContext context) {
    ChangeProvider state = Provider.of<ChangeProvider>(context);
    return Switch(
      value: state.checkValue(), 
      activeColor: state._switchColor,
      onChanged: (value) => state.toggleValue(value),
    );
  }
}

class ChangeProvider extends ChangeNotifier{

  bool _linght = false;
  Color _switchColor = generateColor();
  Color _textColor = generateColor();
  Color _boxColor = generateColor();

  bool get linghtValue => _linght;
  Color get switchColor => _switchColor;
  Color get textColor => _textColor;
  Color get boxColor => _boxColor;

  bool checkValue(){
    return _linght;
  }

  void toggleValue(bool value){
    _linght = value;
    _switchColor = generateColor();
    _textColor = generateColor();
    _boxColor = generateColor();
    notifyListeners();
  }

  static Color generateColor(){
    return Color((math.Random().nextDouble() * 0xFFFFFF).toInt()).withValues(alpha: 1);
  }

}