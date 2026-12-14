void main(){
  final vlad = Person('Vlad', 'Qwerty');
  final vova = Student('Vova', 'Qazxc');
  final ivan = StudentSwimmer('Ivan', 'Wsxcv');
  final misha = StudentAthlet('Misha', 'Edcxz');
//полиморфизм
  final students =[vova,ivan,misha];
  for(var student in students)
  {
    student.whoIm();
  }
//

  vova.grads.add(5);
  ivan.grads.add(3);
  ivan.grads.add(2);

  misha.course = 'A';
  ivan.course ='B';

  vlad.getFullName();
  vova.getFullName();
  ivan.getFullName();
  ivan.study();
  misha.getFullName();
  misha.study();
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

  void whoIm() => print('student'.toUpperCase());

  @override
  void getFullName() => print('$name $surname has: $grads');

}

mixin Learn{
  String? course;
  void study() => print('$course');
}

class StudentSwimmer extends Student with Learn{
  StudentSwimmer(super.name, super.surname);

  @override
  void getFullName(){
    super.getFullName();
    grads.every((grads) => grads>=3) ? print('good') : print('bad');
  }

  @override
  void whoIm() => print('swimmer'.toUpperCase());
}

class StudentAthlet extends Student with Learn{
  static const minPracctic =1;

  StudentAthlet(super.name, super.surname);

  @override
  void whoIm() => print('athlet'.toUpperCase());
}