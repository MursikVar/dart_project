import 'package:bloc_test/flutter_bloc_exemple/color_bloc_exemple.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FlutterBlocExemple extends StatelessWidget {
  const FlutterBlocExemple({super.key});

  @override
  Widget build(BuildContext context) {
    ColorBlocExemple _bloc = BlocProvider.of<ColorBlocExemple>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter BLoC'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: BlocBuilder<ColorBlocExemple,Color>(
          builder: (context, state) => AnimatedContainer(
            duration: Duration(milliseconds: 500),
            width: 100,
            height: 100,
            color: state,
          ),
        ),
      ),
      floatingActionButton:Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: (){
              _bloc.add(RedColorEvent());
            },
            backgroundColor: Colors.red,
          ),
          SizedBox(width: 30,),
          FloatingActionButton(
            onPressed: (){
              _bloc.add(GreenColorEvent());
            },
            backgroundColor: Colors.green,
          ),
        ],
      ) ,
    );
  }
}
