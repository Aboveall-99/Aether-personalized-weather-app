import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';


const apiKey = "45fb1dc9a595aacf80fd8ff0145a6288";
class GetWeather{
  final openWeatherUrl = "https://api.openweathermap.org/data/2.5/weather";


  Future<dynamic> getCurrentWeatherData() async{

    Position? position = await Geolocator.getLastKnownPosition();
    position ??= await Geolocator.getCurrentPosition(locationSettings:LocationSettings(
        accuracy: LocationAccuracy.low
      ));
    var lat = position.latitude;
    var lon = position.longitude;

    http.Response openWeatherResponse = await http.get(Uri.parse("$openWeatherUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric"));

    if (openWeatherResponse.statusCode == 200){
      var data = openWeatherResponse.body;

      return data;
    }
  }

  Future<dynamic> getHourlyWeatherData() async{

    Position? position = await Geolocator.getLastKnownPosition();
    position ??= await Geolocator.getCurrentPosition(locationSettings:LocationSettings(
        accuracy: LocationAccuracy.low
    ));
    var lat = position.latitude;
    var lon = position.longitude;

    http.Response meteoResponse = await http.get(Uri.parse("https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&hourly=temperature_2m,weather_code&current=temperature_2m,weather_code,is_day"));
    return meteoResponse.body;
  }
}