void main(){
  final vlad = Person('Vlad', 'Qwerty');
  final vova = Student('Vova', 'Qazxc');
  final ivan = StudentSwimmer('Ivan', 'Wsxcv');
  final misha = StudentAthlet('Misha', 'Edcxz');


  print(misha.passText);
  print(misha.hightPass);

  misha.passText = '12345';
  print(misha.passText);
  print(misha.hightPass);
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

  set passText (String text){
    if(text.length<4)
    {
      print('error');
      return;
    }
    else{
      _passText = text;
    }
  }

  String _passText = '1234';
  String get passText{
    return _passText;
  }

  String get hightPass{
    final lenght = _passText.length;
    return ('*' * lenght);
  }

  StudentAthlet(super.name, super.surname);

  @override
  void whoIm() => print('athlet'.toUpperCase());
}