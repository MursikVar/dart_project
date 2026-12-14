void main(){
  // final myCar = Car()..model='aaa'..vin = 123;
  // print(myCar);

  final myCar2 = Car(123, 'aaa');
  print(myCar2);

  final newCar = Car.newCar();
  print(newCar.myNewCar());
}

class Car{
  int? vin;
  String? model;

  Car(this.vin, this.model);

  // Car.newCar(){  лучше не использовать, так как идет повтор тела коснтруктора
  //   vin = 1234;
  //   model = 'qwert';
  // }

  Car.newCar() : this(1234,'qwert'); ///при создании своего конструктра с другим названием мы обращаемся 
  ///к главному конструктору(Car) и используем его тело 

  String myNewCar(){
    return ('my new car vin: $vin and model: $model');
  }

  @override
  String toString() {
    return ('My car have name is: $model and have vin is:$vin');
  }
}