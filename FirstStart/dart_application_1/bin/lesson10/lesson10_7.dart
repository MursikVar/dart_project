void main(){
  final myCar = Car(1122, 'qaz');
  print(myCar);

  final myNewCar = Car.newCar();
  print(myNewCar.printMyNewCar());

  final secondCar = Car.secondCar();
  print(secondCar);

  final mapCar = {'vin' : 123432, 'model': 'qasw'};
  final printMapCar = Car.fromJson(mapCar);
  print(printMapCar);
}

class Car{
  int? _vin;
  String? _model;

  Car(this._vin, this._model);

  Car.newCar() : this (1234, 'qwert');

  factory Car.secondCar(){
    return Car(1231, 'wsx');
  }

  factory Car.fromJson( Map<String, dynamic> json){
    final carVin = json['vin'] as int;
    final carModel = json['model'] as String;
    return Car(carVin, carModel);
  }

  String printMyNewCar(){
    return ('my new car: $_model and $_vin');
  }

  @override
  String toString() {
    return ('my car: $_model and $_vin');
  }
}