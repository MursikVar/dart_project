
import 'package:first_home_work/homework4/switch_control.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AnimateConteinet extends StatefulWidget {
  const AnimateConteinet({super.key});

  @override
  State<AnimateConteinet> createState() => _AnimateConteinetState();
}

class _AnimateConteinetState extends State<AnimateConteinet> {
  @override
  Widget build(BuildContext context) {
    ChangeProvider state = Provider.of<ChangeProvider>(context);
    return AnimatedContainer(
      duration: Duration(seconds: 0),
      color: state.boxColor,
      width: 100,
      height: 100,
    );
  }
}