import 'dart:collection';
import 'dart:math';

void main() {
  /// Упражнение 2.1
  /*double temperature = 15;
  double secondTemperature;
  int value = 10;
  int result;
  double resultTemperature;
  String dart = 'Dart';
  String flutter = 'Flutter';
  
  secondTemperature = 1.4;
  value = 4;


  resultTemperature = temperature - secondTemperature;
  result = value + value;
  print('Мне нравится изучать $dart и $flutter');
  print('Сегодня температура на улице $temperature, а завтра планируется похоладание до $resultTemperature');
  print('$value + $value = $result');*/

  ///Упражнение 2.2
  /*double tempInFaringate;
  tempInFaringate = 69.79;
  double tempInCel = (tempInFaringate-32)/1.8;
  var tempInString =  tempInCel.toStringAsFixed(1);
  var a = ((tempInFaringate-32)/1.8).toStringAsFixed(1);
  print(tempInString);
  print(a);*/

  ///Упражнение 2.3
  /*const double a = 3.2;
  const double b = -7.8;
  const double c = 1;
  final double x1;
  final double x2;

  x1 = (-b+sqrt(pow(b, 2)-4*a*c))/(2*a);
  x2 = (-b-sqrt(pow(b, 2)-4*a*c))/(2*a);
  print(x1.toStringAsFixed(2));
  print(x2.toStringAsFixed(2));*/

  ///Упражнение 2.4
  /*DateTime timeNow = DateTime.now();

  String maybeJava = 'Java';
  String maybeFlutter = 'Flutter';*/

  ///Упражнение 3.1
  /*for(int i = 1; i<=100; i++)
  {
    if((i%3==0)&&(i%5==0))
    {
      print('Super Quze');
    }
    else if(i%3==0)
    {
      print('Super');
    }
    else if(i%5==0)
    {
      print('Quze');
    }
    
    else
    {
      print(i);
    }
  }*/

  /// Упражнение 4.1
  // final List<num> number = [1,2.7,5,8.4,10];
  // double summ =0;
  // for(int i =0;i<number.length;i++)
  // {
  //   summ = number[i]+summ;
  // }
  // print(summ);

  /// Упражнение 4.7
  // final List list = [60, 999, 14, "dart1", 45, 95, "dart", 1, 15];
  // var string = "dart";
  // var number = 15;
  // bool stringItog;
  // bool numberItog;
  // bool itog = true;
  // for (int i = 0; i < list.length; i++) {

  //   if (list[i] == string) {
  //     stringItog = true;
  //   } else {
  //     stringItog = false;
  //   }

  //   if(list[i]==number)
  //   {
  //     numberItog = true;
  //   }
  //   else
  //   {
  //     numberItog = false;
  //   }

  //   if()
  // }
  // print(itog);

  /// Упражнение 5.1
  // final list = <int>[
  //   56,
  //   59,
  //   53,
  //   75,
  //   62,
  //   61,
  //   75,
  //   65,
  //   59,
  //   62,
  //   64,
  //   53,
  //   54,
  //   62,
  //   69,
  //   53,
  //   55,
  //   62,
  //   54,
  //   66,
  //   55,
  //   57,
  //   58,
  //   75,
  //   72,
  //   55,
  //   51,
  //   56,
  //   71,
  //   66,
  //   57,
  //   56,
  //   59,
  //   73,
  //   68,
  //   57,
  //   50,
  //   54,
  //   62,
  //   68,
  //   59,
  //   64,
  //   59,
  //   59,
  //   71,
  //   68,
  //   57,
  //   54,
  //   53,
  //   72,`
  // ];

  // final mySet = <int>{};
  // mySet.addAll(list);
  // int summ = 0;
  // double arifmet =0;
  // print(mySet);
  // for(final secondSet in mySet)
  // {
  //   summ = secondSet+summ;
  // }
  // arifmet = summ / mySet.length;
  // print(summ);
  // print(arifmet);

  /// Упражнение 5.2
  // const a = {5, 7};
  // const b = {7, 10};
  // double summ = 0;
  // var c = <int>{};
  // var d = <int> {};
  // c = a.intersection(b);
  // d = a.union(b);
  // d.removeAll(c);
  // print(c);
  // print(d);
  // for(final e in d)
  // {
  //   summ = e+summ;
  // }
  // print(summ);

  /// Упражнение 6.1
  // int k = 0;
  // int koll = 0;
  // int summ = 0;
  // var notOrder;
  // final pizzaPrices = {
  //   'Venice': 289,
  //   'Double Cheese': 359,
  //   'Roman Margherita': 299,
  // };

  // for (var pizzaMenu in pizzaPrices.entries) {
  //   print('В налиции пицца ${pizzaMenu.key} -> по цене: ${pizzaMenu.value}');
  // }

  // const myOrder = ['Venice', 'Double Cheese', 'Roman Margherita'];

  // pizzaPrices.addAll({'Pepperoni':  199});
  // pizzaPrices.addAll({'SantaMonika':  1990});

  // for(var entry in pizzaPrices.entries )
  // {
  //   koll++;
  //   for(var order in myOrder)
  //   {
  //     if(order == entry.key)
  //     {
  //       k++;
  //       summ=entry.value + entry.value;
  //     }
  //     else
  //     {
  //       notOrder=entry.key;
  //     }
  //   }
  // }
  // print("Было заказано $k пиццы из $koll, на сумму $summ\n Пиццы $notOrder нету в меню");

  /// Упражнение 8.1

  // const myLists1 = [
  //   'a',
  //   'ab',
  //   'abc',
  // ];

  // const myLists2 = [
  //   'abcde',
  //   'ab',
  //   'abc',
  // ];

  // const  myLists3 = [];

  // final total = myLists1
  //     .map((element) => element.length)
  //     .reduce((summ, element) => summ + element);
  // final total2 = myLists2
  //     .map((element) => element.length)
  //     .reduce((summ, element) => summ + element);
  // final total3 = myLists3
  //     .map(
  //       (element) => {
  //         if (element == null) {element =  0} else {element.length}.reduce((summ, element) => summ + element,)
  //       },
  //     );

  // print('$total , $total2,  $total3');

  /// Упражнение 8.2
  ///
  ///
  // const myList1 = [1, -10, 9, -1];
  // const myList2 = [-1, -2, -3];
  // const myList3 = [];
  // const myList4 = [1,2];
  // final totalList;
  // final secondList = myList1;
  // print('Входные данные \n${myList1} \n${myList2} \n${myList3} \n${myList4}');
  // if(secondList.isNotEmpty)
  // {
  //   totalList = secondList.where((element) => !element.isNegative,).reduce((summ, element) =>summ + element ,);

  // }
  // else
  // {
  //   totalList = 0;
  // }

  // print("Выходные данные: \n${myList1} => ${totalList}");

  /// Упражнение 8.3
  /// !-------------------------сделать ---------------------------!
  ///
  // const wordValue = [
  //   "dart",
  //   "abc",
  //   "good luck",
  // ];

  // // .reduce((value, element) => value * element.toInt());

  // final summElement = wordValue.map((word) => word.replaceAll(" ", "").length).toList();
  // final totalList = summElement.map((el) => ,);

  // // print(summElement);
  // print(totalList);
  //!-------------------------сделать ---------------------------
}
