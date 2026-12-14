// Future.delayed() - выполенеие после задержки
void main() {
  print('Start worikn function main');

  final myFuture = Future.delayed(Duration(seconds: 3), () {
    print('Future start working');
    // return ('Good');
    throw 'Server disconnect';
  });

  myFuture
      .then((result) => print('Result: $result'))
      .catchError((error) => print('Error: $error'), test: (error) => error.runtimeType == String)
      .whenComplete(() => print('Future finish work'));

  print('Finish work function main');
}
