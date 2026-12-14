class Car{
  int? _vin;
  String? _model;

  Car(this._vin, this._model);

  Car.newCar() : this(1234,'qwert');

  @override
  String toString() {
    // TODO: implement toString
    return ('my car as model: $_model and vin: $_vin');
  }
}