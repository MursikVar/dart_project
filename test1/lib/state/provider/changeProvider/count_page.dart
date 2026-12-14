import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class MyCountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    CountProvider _state = Provider.of<CountProvider>(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'ChangeNitifierProvider Example',
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 30),
          Text(
            '${_state.counterValue}',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          Wrap(
            children: [
              // 1 вариант использования Provider
              IconButton(
                onPressed: () => _state._decrementCounter(),
                icon: Icon(Icons.remove, color: Colors.red),
              ),
              IconButton(
                onPressed: () => _state._resertCounter(),
                icon: Icon(Icons.restart_alt, color: Colors.blue),
              ),
              // 2 вариант использования Privider, используя слушателя
              Consumer<CountProvider>(
                builder: (context, value, child) {
                  return IconButton(
                    onPressed: () => value._incrementCounter(),
                    icon: Icon(Icons.add, color: Colors.green),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}





class CountProvider extends ChangeNotifier {
  int _counter = 0;

  int get counterValue => _counter;

  void _incrementCounter() {
    _counter++;
    notifyListeners(); //отвечает за отправку уведломлений или событий
  }

  void _decrementCounter() {
    _counter--;
    notifyListeners(); //отвечает за отправку уведломлений или событий
  }

  void _resertCounter(){
    _counter =0;
    notifyListeners();
  }
}