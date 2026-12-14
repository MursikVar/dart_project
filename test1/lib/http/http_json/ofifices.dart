class OfficesList {
  List<Office> offices;
  OfficesList({required this.offices});

  factory OfficesList.formJson(Map<String, dynamic> json){
    var officesJson = json['offices'] as List;
    List<Office> officesList = officesJson.map((e) => Office.fromJson(e)).toList(); /*перебираем список всех офисов и мапим каждый объект офис, 
    вызывая метод fromJson, а затем помещаем каждый объект map в новый
    список с помощью метода toList(), и сохраняется в переменную */

    return OfficesList(offices: officesList);
  }
}

class Office {
  final String name;
  final String address;
  final String image;

  Office({required this.name, required this.address, required this.image});

  factory Office.fromJson(Map<String, dynamic> json) {
    return Office(
      name: json['name'] as String, 
      address: json['address'] as String, 
      image: json['image'] as String
    );
  } // фабричный конструктор отвечает за дисериализацию наших данных из Json  в данные нашего типа из конструктора Office
}
