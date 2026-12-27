
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../app data/navigation_bar.dart';
import '../utilities/current_period.dart';
import 'current_weather_screen.dart';
import 'index_screen.dart';
import 'forecast.dart';
import 'locations.dart';


class Mainstream extends StatefulWidget {
  const Mainstream({super.key,this.weatherData, this.meteoWeatherData});

  final dynamic weatherData;
  final dynamic meteoWeatherData;

  @override
  State<Mainstream> createState() => _MainstreamState();
}

class _MainstreamState extends State<Mainstream> {

  @override
  void initState() {
    getBackground();
    super.initState();
  }
  int _selectedIndex = 0;
  late LottieBuilder currentBackground;
  late ApiData apiData;
  late String background;

  void getBackground(){
    apiData = ApiData();
    background = apiData.isNightFromDate();


    LottieBuilder nightBackground = Lottie.asset(
      "assets/animations/Background Full Screen-Night.json",
      fit: BoxFit.cover,
      repeat: true,
    );
    LottieBuilder afternoonBackground = Lottie.asset(
      "assets/animations/Morning Background.json",
      fit: BoxFit.cover,
      repeat: true,
    );
    LottieBuilder morningBackground = Lottie.asset(
      "assets/animations/Cold Mountain Background.json",
      fit: BoxFit.cover,
      repeat: true,
    );


    if(background == "night"){
      currentBackground = nightBackground;
    }
    else if(background == "morning"){
      currentBackground = morningBackground;

    }
    else if(background == "afternoon"){
      currentBackground = afternoonBackground;
    }
    else if(background == "evening"){
      currentBackground = nightBackground;
    }
  }
  Color kActiveColor = Colors.blue;
  Color kInactiveActiveColor = Colors.black;
  Color kActiveColorLove = Colors.purple;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: BNavigationBar(
          onTapHome: (){
            setState(() {
              _selectedIndex = 0;
            });
          },
          onTapSignal: (){
            setState(() {
              _selectedIndex = 1;
            });
          },
          onTapLove: (){
            setState(() {
              _selectedIndex = 2;
            });
          },
          onTapPerson: (){
            setState(() {
              _selectedIndex = 3;
            });
          },
          colorHome: _selectedIndex == 0? kActiveColor: kInactiveActiveColor,
          colorSignal: _selectedIndex == 1? kActiveColor: kInactiveActiveColor,
          colorLove: _selectedIndex == 2? kActiveColorLove: kInactiveActiveColor,
          colorPerson: _selectedIndex == 3? kActiveColor: kInactiveActiveColor
      ),
      body:
        Stack(
          children: [
            Positioned.fill(
                child:currentBackground
            ),
            IndexedStack(
              index: _selectedIndex,
              children: [
                CurrentWeatherScreen(weatherData: widget.weatherData, hourlyWeather: widget.meteoWeatherData),
                ComfortIndexScreen(weatherData: widget.weatherData, meteoWeatherData: widget.meteoWeatherData),
                Forecast(hourlyData: widget.meteoWeatherData, weatherData: widget.weatherData,),
                Locations(weatherData: widget.weatherData)
              ],
            ),
          ],
        )
    );
  }
}
