import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';

class ScopedModelApp extends StatefulWidget {
  const ScopedModelApp({super.key});

  @override
  State<ScopedModelApp> createState() => _ScopedModelAppState();
}

class _ScopedModelAppState extends State<ScopedModelApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scoped Model'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          ScopedModel<MyModelState>(
            model: MyModelState(),
            child: _AppRootWidget(),
          ),
        ],
      ),
    );
  }
}

class _AppRootWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Text('Root Widget', style: Theme.of(context).textTheme.displaySmall),
          SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [Counter(), Counter()],
          ),
        ],
      ),
    );
  }
}

class Counter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScopedModelDescendant<MyModelState>(
      rebuildOnChange: true,
      builder: (context, child, model) {
        return Card(
          color: Colors.amberAccent,
          child: Column(
            children: [
              Text('Child Widget'),
              Text('${model.valueCounter}', style: Theme.of(context).textTheme.displaySmall),
              Wrap(
                children: [
                  IconButton(
                    onPressed: () => model._incrementCounter(),
                    icon: Icon(Icons.add, color: Colors.green),
                  ),
                  IconButton(
                    onPressed: () => model._restartCounter(), 
                    icon: Icon(Icons.restart_alt, color: Colors.blueGrey)
                  ),
                  IconButton(
                    onPressed: () => model._decrementtCounter(),
                    icon: Icon(Icons.remove, color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class MyModelState extends Model {
  int _counter = 0;

  int get valueCounter => _counter;

  void _incrementCounter() {
    _counter++;
    notifyListeners();
  }

  void _decrementtCounter() {
    _counter--;
    notifyListeners();
  }

  void _restartCounter(){
    _counter = 0;
    notifyListeners();
  }
}
