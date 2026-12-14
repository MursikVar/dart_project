void main(){
  final vlad = Person('Vlad', 'Vas');
  final vova = Student('Vova', 'Qwwer');

  vova.grads.add(4);

  vlad.getFullName();
  vova.getFullName();
}

class Person{
  String name;
  String surName;

  Person(this.name, this.surName);

  void getFullName() => print('$name $surName');
}

class Student extends Person{
  List<int> grads = [];

  Student(super.name, super.surName);
}