void main(){
  final vlad = Person('Vlad', 'Vas');
  final vova = Student('Vova', 'Qwwer');

  vova.grads.add(4);
  vova.grads.add(5);

  vlad.getFullName();
  vova.getFullName();
}

class Person{
  String name;
  String surname;

  Person(this.name, this.surname);

  void getFullName() => print('$name $surname');
}

class Student extends Person{
  List<int> grads = [];

  Student(super.name, super.surname);

  @override
  void getFullName(){
    super.getFullName();
    print(grads);
  }

  // @override
  // void getFullName(){
  //   print('$name $surname has grads: $grads');
  // }
}