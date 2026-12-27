import 'package:http/http.dart' as http;
import 'location.dart';


const apiKey = String.fromEnvironment("OWM_API_KEY");
class GetWeather{
  final openWeatherUrl = "https://api.openweathermap.org/data/2.5/weather";


  Future<dynamic> getCurrentWeatherData() async{

    GetLocation location = GetLocation();
    await location.getPosition();
    var lat = location.lat;
    var lon = location.lon;


    http.Response openWeatherResponse = await http.get(Uri.parse("$openWeatherUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric"));

    if (openWeatherResponse.statusCode == 200){
      var data = openWeatherResponse.body;
      return data;
    }
  }

  Future<dynamic> getHourlyWeatherData() async{

    GetLocation location  = GetLocation();
    await location.getPosition();
    var lat = location.lat;
    var lon = location.lon;

    http.Response meteoResponse = await http.get(Uri.parse("https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&hourly=temperature_2m,weather_code&current=temperature_2m,weather_code,is_day"));
    if (meteoResponse.statusCode == 200){
      var data = meteoResponse.body;
      return data;
    }
  }

  Future<dynamic> getCity(String cityName) async{
    GetLocation location = GetLocation();
    await location.getPosition();

    http.Response cityWeatherResponse = await http.get(Uri.parse("$openWeatherUrl?q=$cityName&appid=$apiKey&units=metric"));

    if (cityWeatherResponse.statusCode == 200){
      var data = cityWeatherResponse.body;
      return data;
    }
  }
}