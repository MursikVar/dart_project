import 'package:bloc_test/stream_bloc/color_bloc.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  ColorBloc _bloc = ColorBloc();

  @override
  void dispose() {
    _bloc.dispose;
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BLoC with Stream'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: StreamBuilder(
          stream: _bloc.outputStateStream,
          initialData: Colors.deepOrange,
          builder: (context, asyncSnapshot) {
            return AnimatedContainer(
              height: 100,
              width: 100,
              color: asyncSnapshot.data,
              duration: Duration(milliseconds: 500),
            );
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: () {
            _bloc.inputEventSink.add(ColorEvent.event_blue);
          }, backgroundColor: Colors.blue),
          SizedBox(width: 20),
          FloatingActionButton(onPressed: () {
            _bloc.inputEventSink.add(ColorEvent.event_green);
          }, backgroundColor: Colors.green),
        ],
      ),
    );
  }
}