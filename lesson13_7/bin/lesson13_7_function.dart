import 'dart:async';

StreamSubscription<int>? subscription;

void main() {
  readStream();
}

void readStream() {
  final stream = Stream.periodic(
    Duration(seconds: 1),
    (tick) {
      if (tick == 2) {
        throw Exception('Error');
      }
      return tick;
    },
  ).take(5);

  stream
      .where(
        (number) => number % 2 == 0
      )
      .map(
        (event) => event * 10
      )
      .listen(
        (data) {
          print(data);
        },
        onDone: () => print('Finish'),
        onError: (Object error) {
          print(error);
        },
        cancelOnError: false,
      );

  Future.delayed(
    Duration(seconds: 7),
    () {
      print('Stop');
      subscription?.cancel();
    },
  );
}
