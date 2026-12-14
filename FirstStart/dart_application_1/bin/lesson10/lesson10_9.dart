void main()
{
  late var pizza = Pizza().orderPizza();
  print(pizza);
}

class Pizza{
  late String name;
  late double price;

  Pizza(){
    name = 'qwe';
    price  = 10.1;
  }

  String orderPizza(){
    print('Coocking pizza.....');
    return ('Pizza $name is ready');
  }

  @override
  String toString() => 'Pizza name: $name and price: $price';
}