import 'dart:async';

StreamSubscription<int>? subscription;

void main() {
  final stream = Stream.periodic(
    Duration(seconds: 1),
    (tick){
      if(tick ==2)
      {
        throw Exception('Exception tick =2');
      }
      return tick;
    } ,
  ).take(5);
  
  stream.listen(
    (data) {
      print(data);
    },
    onDone: () => print('finish') ,
    onError: (Object error) {
      print(error);
    },
    cancelOnError: true
  );

  Future.delayed(Duration(seconds: 7),() {
    print('Stop');
    subscription?.cancel();
  },);
}


