import 'dart:async';

StreamSubscription<int>? subscription;
StreamSubscription<int>? subscription1;

void main() {
  /* Однопоточный тип
   final stream = Stream.periodic(Duration(seconds: 1), (tick) => tick);
   subscription = stream.listen((data) => print(data),);

   /*Отмена подписки на поток */
   Future.delayed(Duration(seconds: 15), () {
    print('Exit');
    subscription?.cancel();
   });
   
   /*Постановка на паузу подписки на поток */
   Future.delayed(Duration(seconds: 5) ,() {
    print('Stop');
    subscription?.pause();
   });

   /*Возобновление подписки на поток */
   Future.delayed(Duration(seconds: 8), (){
    print('Run');
    subscription?.resume();
   });
   */

  ///Широковещательный тип

  final stream = Stream.periodic(Duration(seconds: 1), (tick) => tick).asBroadcastStream();
  subscription = stream.listen((data) {
    print(data);
  });

  subscription1 = stream.listen((data) {
    print(data);
  });

  Future.delayed(Duration(seconds: 10), () {
    print('Stop');
    subscription?.cancel();
  });

  Future.delayed(Duration(seconds: 5), () {
    print('Stop 1');
    subscription1?.cancel();
  });
}
