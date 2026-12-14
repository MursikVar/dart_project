void main(){
  // final myCar = Car()..model='aaa'..vin=123;
  // print(myCar);

  final myCar2 = Car(123, 'aaa');
  print(myCar2);
}

class Car{
  int? vin;
  String? model;

  // Car();  - конструктор по умолчанию 

  // Car(int vin, String model){ //собственный конструктор 
  //   this.vin = vin;
  //   this.model = model;
  // }
  Car(this.vin, this.model); // короткая запись собственного конструктора, описанного выше

  @override
  String toString() {
    return ('My car have name is: $model and have vin is:$vin');
  }
}