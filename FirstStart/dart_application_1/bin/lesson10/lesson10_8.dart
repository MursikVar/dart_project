void main(){
  final myCar = Car(1234, 'qwer');
  print(myCar);
  Car.numOfWheels = 4;
  myCar.checkMove();
  Car.setWheels(4);
}

class Car{
  int? _vin;
  String? _model;
  static int numOfWheels = 3;

  Car(this._vin, this._model){
    var t = time(500, 80.0);
    print('time: $t');
  }

  void checkMove()
  {
    numOfWheels<4 ? print('broken') : print('good'); // =>
    // if(numOfWheels < 4)
    // {
    //   print('broken');
    // }
    // else{
    //   print('good');
    // }

  }

  static double time(int dist, double spead) => dist/spead;

  static void setWheels(int value){
    if(value==4)
    {
      numOfWheels = value;
    }
    else{
      print('Erorr');
    }
  }

  @override
  String toString() {
    return ('my car: $_model and $_vin');
  }
}