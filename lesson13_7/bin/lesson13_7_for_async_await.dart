void main() async{
  await readStreamAsyncForLoop();
}

Future<void> readStreamAsyncForLoop() async{
  final stream = Stream.fromIterable([1,2,3,4,5,6,7,8,9,10]);
  try{
    await for(var data in stream)
    {
      print(data);
      throw Exception('Erorr');
    }
  }
  on Exception catch (error){
    print(error);
  }
  finally{
    print('Finish');
  }

  
}

