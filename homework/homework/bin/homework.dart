import 'dart:async';

StreamSubscription<int>? subscription;

void main() {
  countdown(5);
}

void countdown(int n) {
  final countdown =
      Stream.periodic(Duration(seconds: 1), (tick) => tick).take(n + 1);

  countdown.listen(
    (data) {
      print(data);
    },
    onDone: () {
      print('Готово');
    },
    onError: (Object error){
      print(error);
    },
    cancelOnError: false
  );

  Future.delayed(Duration(seconds: n+4),(){
    print('Finish');
    subscription?.cancel();
  });
}
