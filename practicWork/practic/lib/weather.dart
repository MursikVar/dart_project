class Weather {
  final String lastUpdate;
  final String cityName;

  final double tempC;
  final double feelsLikeC;
  final String condition;

  Weather({
    required this.lastUpdate,
    required this.cityName,
    required this.tempC, 
    required this.feelsLikeC,
    required this.condition,
  });

  factory Weather.fromJson(Map<String, dynamic> json ) {
    final curruntData = json['current'];
    // final locitonData = json['location'];
    final conditionData = curruntData['condition'];
    return Weather(
      lastUpdate: curruntData['last_updated'],
      // cityName: locitonData['name'], 
      cityName: json['location']['name'], 
      tempC: curruntData['temp_c'].toDouble(),
      feelsLikeC: curruntData['feelslike_c'].toDouble(),
      condition: conditionData['text']
    );
  }

  @override
  String toString() => ''' 
    Last updated: $lastUpdate
    Temperatura: $tempC C
    Feeals Like: $feelsLikeC C
    Weather condition: $condition
  ''';
}