import 'package:bloc_test/bloc_network/pages/homepages.dart';
// import 'package:bloc_test/flutter_bloc_exemple/color_bloc_exemple.dart';
// import 'package:bloc_test/flutter_bloc_exemple/exemple.dart';
// import 'package:bloc_test/stream_bloc/app.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo', 
      // home: const MyHomePage()
      // home: BlocProvider(
      //   create: (context) => ColorBlocExemple(),
      //   child: FlutterBlocExemple()
      // ),
      home: HomePages(),
    );
  }
}


