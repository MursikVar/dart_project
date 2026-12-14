void main(){
    final cat = Cat();
    print(cat.isAlive);
    cat.eat();
    cat.meow();
    cat.move();
    print(cat);
}

abstract class Animal{
    bool isAlive;

    Animal({required this.isAlive});

    void eat();
    void move();

    @override
  String toString(){
    return ('I am $runtimeType');
  }
}

class Cat extends Animal{
    Cat() :super(isAlive: false);

  @override
  void eat() => print('A');

  @override
  void move() => print('B');

  void meow() => print('C');

}