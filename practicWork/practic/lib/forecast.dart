class Forecast {
  final String date;
  final double minTapeC;
  final double maxTapeC;
  final String condition;

  Forecast({
    required this.date, 
    required this.minTapeC,
    required this.maxTapeC,
    required this.condition
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    final conditionData = json['day']['condition'];
    return Forecast(
      date: json['date'],
      minTapeC: json['day']['mintemp_c'].toDouble(), 
      maxTapeC: json['day']['maxtemp_c'].toDouble(), 
      condition: conditionData['text']);
  }

  @override
  String toString() => '''
    Date: $date
    Temperature: ${maxTapeC-minTapeC}
    Condition: $condition
  ''';
}