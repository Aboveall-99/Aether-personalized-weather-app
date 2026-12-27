import 'package:flutter/material.dart';
import '../networking/weather.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'main_screen.dart';



class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    getWeather();
    super.initState();
  }


  GetWeather weather = GetWeather();

  void getWeather() async {
    var openWeatherData = await weather.getCurrentWeatherData();
    var meteoWeatherData = await weather.getHourlyWeatherData();
    Navigator.push(context, MaterialPageRoute(builder: (context){
      return Mainstream(
        weatherData: openWeatherData,
        meteoWeatherData: meteoWeatherData,
      );
    }));
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SpinKitCubeGrid(
                  size: 50,
                  color: Colors.blue,
                ),
              ),
              Text("Loading Weather Data...",
              style: TextStyle(
                fontFamily: "MonaSans",
                color: Colors.black
              ),
              )
            ],
          ),
        )

    );
  }
}
