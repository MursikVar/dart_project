void main(){
  
  final myCar = Car();
  myCar.vin = 11222;
  myCar.model = 'BMW';
  print(myCar);

  final newCar = Car()..vin=1234..model='popa';
  // newCar.vin = 1234;
  // newCar.model = 'POPA';
  // каскадный оператор .. позволяет определить несколько присвоений одному и тому же объекту без повторений имени самого объекта
  print(newCar.printMyNewCar());
}

class Car{
  int? vin;
  String? model;

  String printMyNewCar(){
    return ('My new car have model as: $model and vin: $vin');
  }

  @override
  String toString() {
    return ('This car: $model have vin a: $vin');
  }

}