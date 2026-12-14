import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ColorEvenExemple {}

class RedColorEvent extends ColorEvenExemple {}

class GreenColorEvent extends ColorEvenExemple {}

class ColorBlocExemple extends Bloc<ColorEvenExemple,Color>{
  ColorBlocExemple() : super(Colors.red){
    on<RedColorEvent>((event, emit) => emit(Colors.red));
    on<GreenColorEvent>((event, emit) => emit(Colors.green));
  }

}

