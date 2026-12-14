void main(){
  final vlad = Person('Vlad', 'Qwerty');
  final vova = Student('Vova', 'Qazxc');
  final ivan = StudentSwimmer('Ivan', 'Wsxcv');
  final misha = StudentAthlet('Misha', 'Edcxz');
  final some = SomeStudents();

  vova.grads.add(5);
  ivan.grads.add(3);
  ivan.grads.add(2);

  vlad.getFullName();
  vova.getFullName();
  ivan.getFullName();
  misha.getFullName();
  some.getFullName();
}


class Person{
  String name;
  String surname;

  Person(this.name,this.surname);

  void getFullName() => print(' $name $surname');
}

class Student extends Person{
  List<int> grads =[];

  Student(super.name, super.surname);

  @override
  void getFullName() => print('$name $surname has: $grads');
}

class StudentSwimmer extends Student{
  StudentSwimmer(super.name, super.surname);

  @override
  void getFullName(){
    super.getFullName();
    grads.every((grads) => grads>=3) ? print('good') : print('bad');
  }
}

class StudentAthlet extends Student{
  static const minPractic = 1;

  StudentAthlet(super.name, super.surname);
}

class SomeStudents implements StudentSwimmer{
  @override
  List<int> grads = [];

  @override
  String name = 'myName';

  @override
  String surname = 'mySurname';

  @override
  void getFullName() => print('$surname $name');
}