void main(){
  final car1 = Car(1, 'A');
  final car2 = Car('2', 'B');

  print(car1.id.runtimeType);
  car1.move(100);
  print(car2.id.runtimeType);
  car2.move('200');
}

class Car<T>{
  T id;
  String name;
  Car(this.id, this.name);

  void move<T>(T speed){
    print('$name $id $speed');
  }
}