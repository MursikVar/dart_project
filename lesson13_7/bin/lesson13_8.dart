import 'dart:async';

void main() {
  // final syncResult = syncGenerator();
  // print(syncResult);

  // final asyncReuslt = asyncGenerator();
  // asyncReuslt.listen(
  //   (event) => print(event),
  // );
  
  usingStreamController();
}

void usingStreamController() {
  final streamController = StreamController<String>();
  final stream = streamController.stream; // фактический поток данных 
  final sink = streamController.sink; // приемник событий 

  stream.listen((data) {
    print(data);
  }, onDone: () {
    ('Finish');
  }, onError: (Object error) {
    print(error);
  }, cancelOnError: false);

  sink.add('1');
  sink.add('2');
  sink.add('3');
  sink.addError(Exception('Error'));
  sink.add('5');
  sink.add('6');

  sink.close();
}

Iterable<int> syncGenerator() sync* {
  for (int i = 1; i <= 100; i++) {
    yield i;
  }
}

Stream<int> asyncGenerator() async* {
  for (int i = 1; i <= 100; i++) {
    yield i;
  }
}
