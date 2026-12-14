Future<void> main() async{
  print('Start worikn function main');
  try{
    final myFuture = await loadData();
    print(myFuture);
  }catch(erorr){
    print(erorr);
  }finally{
    print('\npleas chek result on server\n');
  }

  print('Future finish work');

  print('=================\n');
  
  String first = await firstName();
  String last = await lastName();
  String hello = await helloName('$first $last');
  print(hello);
}

Future<String> loadData() {
  return   Future.delayed(Duration(seconds: 3), () {
    print('Future start working');
    return 'Good';
    // throw 'Server disconnect';
  });
}

Future<String> firstName(){
  return Future.value('Mark');
}

Future<String> lastName(){
  return Future.value('Varechkin');
}

Future<String> helloName(String name){
  return Future.value('Hello: $name');
}