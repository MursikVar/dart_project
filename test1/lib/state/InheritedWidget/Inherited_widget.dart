import 'package:flutter/material.dart';

class InheritedWidgetes extends StatefulWidget {
  const InheritedWidgetes({super.key});

  @override
  State<InheritedWidgetes> createState() => _InheritedWidgetsState();
}

class _InheritedWidgetsState  extends State<InheritedWidgetes> {
  int _counter = 0;

  int get counterValue => _counter;

  void _incrementCounter() => setState(() => _counter++);
  void _decrementCounter() => setState(() => _counter--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('InheritedvWidget'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          MyInheritedWidget(
            child: AppRootWidget(), 
            myState: this)
        ],
      ),
    );
  }
}

class AppRootWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
  final rootWidgetState = MyInheritedWidget.of(context).myState;
    return Card(
      child: Column(
        children: [
          Text('(Root Widget)',
           style: Theme.of(context).textTheme.headlineMedium,
           ),
          Text('${rootWidgetState.counterValue}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Counter(),
              Counter()
            ],
          )
        ],
      ),
    );
  }
}

class Counter extends StatelessWidget {
  @override
    Widget build(BuildContext context) {
    final rootWidgetState = MyInheritedWidget.of(context).myState;
    return Card(
      color: Colors.yellowAccent,
      child: Column(
        children: [
          Text('Child Widget'), 
          Text('${rootWidgetState.counterValue}',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          Wrap(
            children: [
              IconButton(
                onPressed: () => rootWidgetState._decrementCounter(),
                icon: Icon(Icons.remove, color: Colors.red,)
              ),
              IconButton(
                onPressed: () => rootWidgetState._incrementCounter(), 
                icon: Icon(Icons.add, color: Colors.green,)
              )
            ],
          )
        ],
      ),
    );   
  }
}

class MyInheritedWidget extends InheritedWidget {
  final _InheritedWidgetsState myState;

  MyInheritedWidget({super.key, required super.child, required this.myState});
  
  @override
  bool updateShouldNotify(covariant MyInheritedWidget oldWidget) {
    return myState.counterValue != oldWidget.myState.counterValue;
  }

   static MyInheritedWidget of(BuildContext context){
    return context.dependOnInheritedWidgetOfExactType()!;
   }
}