class Config {
  Config._internal(); // скрываем коструктор данного класса 

  static final _instance = Config._internal();

  factory Config() => _instance;

  String apiKey = '16ee6b6a149b480895863108250307 ';

  String baseUrl = 'http://api.weatherapi.com/v1';

  String currentUrl = 'current.json';
  String forecastUrl ='forecast.json';
}