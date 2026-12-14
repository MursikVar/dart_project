void main(){
  // final record = ('A','B', 3);
  (String, String, int) record = ('A','B', 3); // позиционные поля 
  print(record);

  ({String name, String name2, int value}) record1 = ( name:'A', name2: 'B', value: 3); // именнованые поля
  print(record1);

  (int, {String name, String name2}) mexRecord = (name2: 'B', name: 'A', 3); // Сместь чередованных и именных полей
  print(mexRecord);

  final computer = (brand: 'A',memory: 12, pocessor:(name:'B', factory: 2.3)); // Вложенность полей
  print(computer);
}
