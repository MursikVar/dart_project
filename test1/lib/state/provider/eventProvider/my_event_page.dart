import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyEventPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final _value = Provider.of<int>(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Stream Provider example', style: Theme.of(context).textTheme.displaySmall,),
          SizedBox(height: 50,),
          Text('${_value.toString()}', style: Theme.of(context).textTheme.displayMedium,)
        ],
      ),
    );
  }
}

