import 'package:flutter/material.dart';
import '../utilities/constants.dart';
import '../utilities/customs.dart';
import '../networking/weather.dart';
import 'dart:convert';
import '../utilities/dialog.dart';
import '../app data/get_city_lottie_icon.dart';
import 'package:lottie/lottie.dart';


class Locations extends StatefulWidget {
  const Locations({super.key,required this.weatherData});

  final dynamic weatherData;

  @override
  State<Locations> createState() => _LocationsState();
}

class _LocationsState extends State<Locations> {

  @override
  void initState() {
    getCurrentLocationInfo();
    getLottieIcon();
    super.initState();
  }

  late String cityName;
  var cityWeather;
  late double currentTemp;
  late String currentCityName;
  late int condition;
  late double tempMin;
  late double tempMax;
  late String weatherText;
  late var cityTemp;
  late var cityMaxTemp;
  late var cityMinTemp;
  late var cityDescription;
  late int searchedCityIconCode;

  late GetCityLottieIcon lottieIcon;
  late LottieBuilder cityIcon;
  late LottieBuilder searchedCityLottieIcon;

  LottieBuilder defaultIcon = Lottie.asset(
    'assets/animations/loading2.json',
    height: 50,
    width: 50,
    fit:BoxFit.contain,
  );




  void getCityWeather(){
    var cityData = jsonDecode(cityWeather);
    cityTemp = cityData["main"]["temp"];
    cityMaxTemp = cityData["main"]["temp_max"];
    cityMinTemp = cityData["main"]["temp_min"];
    cityDescription = cityData["weather"][0]["description"];
    searchedCityIconCode = cityData["weather"][0]["id"];
  }

  void nullValue(){
    LocationDialog dialog = LocationDialog();
    dialog.showDialog(locationDesc: " ", locationMessage: "City not found!");
  }

  void getCityTemp() async{
    try {
      GetWeather weather = GetWeather();
      cityWeather = await weather.getCity(cityName);
      setState(() {
        getCityWeather();
      });
    }
    catch(e){
      setState(() {
        nullValue();
      });
    }
  }

  void getCurrentLocationInfo(){
    var decodedWeather = jsonDecode(widget.weatherData);
    currentTemp = decodedWeather["main"]["temp"];
    currentCityName = decodedWeather["name"];
    condition = decodedWeather["weather"][0]["id"];
    tempMin = decodedWeather["main"]["temp_min"];
    tempMax = decodedWeather["main"]["temp_max"];
    weatherText = decodedWeather["weather"][0]["description"];
  }

  void getLottieIcon(){
    lottieIcon = GetCityLottieIcon();
    cityIcon = lottieIcon.getCityIcon(condition);
  }

  void getSearchedCityIcon() async{
    searchedCityLottieIcon = await lottieIcon.getCityIcon(searchedCityIconCode);
  }

  String getCityName(){
    try {
      return cityName;

    }
    catch(e){
      setState(() {
        cityName = "______";
      });
    }
    return "______";
  }

  double getTemp(){
    try {
      return cityTemp;
    }
    catch(e){
      setState(() {
        cityTemp = "______";
      });
    }
    return 0.00;
  }

  double getCityMaxTemp(){
    try {
      return cityMaxTemp;
    }
    catch(e){
      setState(() {
        cityMaxTemp = "______";
      });
    }
    return 0.00;
  }

  double getCityMinTemp(){
    try {
      return cityMinTemp;
    }
    catch(e){
      setState(() {
        cityMinTemp = "______";
      });
    }
    return 0.00;
  }

  String getCityDescription(){
    try {
      return cityDescription;

    }
    catch(e){
      setState(() {
        cityDescription = "______";
      });
    }
    return "______";
  }

  LottieBuilder getCityLottieIcon(){
    try{
      return searchedCityLottieIcon;
    }
    catch(e){
      setState(() {
        getSearchedCityIcon();
      });
    }

    return defaultIcon;
  }









  @override
  Widget build(BuildContext context) {


    double radius = 45;
    double radiusTemp = 15;


    return Scaffold(
      backgroundColor: Colors.transparent,
      body:
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Text("Locations.",
                  style: kTitleText,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: GlassContainer(
                    radius: radius,
                    child: Row(
                      children: [
                        TextButton(
                          onPressed: (){
                            getCityTemp();
                            getCityLottieIcon();
                          },
                          child: Tooltip(
                            message: "Click the search button twice to reveal icon",
                            child: Icon(
                              Icons.search,
                              size: 25,
                              color: Colors.black.withValues(alpha: 0.5),
                            ),
                          )
                        ),
                        Expanded(
                          child: TextField(
                            style: kContainerTitleTextStyle,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.transparent,
                              hintText: "Search for a city",
                            ),
                            onChanged: (value){
                              setState(() {
                                cityName = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              GlassContainer(
                  radius: radiusTemp,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: Colors.blueAccent,
                          size: 15,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text("MY LOCATION",
                        style: kContainerLocationTextStyle,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(currentCityName,
                          style: kLocationCityTextStyle,
                        ),
                        Row(
                          children: [
                            cityIcon,
                            Text(
                              "${currentTemp.toStringAsFixed(0)}°",
                              style: kLocationNumberTextStyle,
                            ),
                          ],
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(weatherText,
                        style: kContainerTitleTextStyle,
                        ),
                        Text(" . H:${tempMax.toStringAsFixed(0)}° L:${tempMin.toStringAsFixed(0)}°",
                        style: kContainerTitleTextStyle,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              //Citys
              GlassContainer(
                radius: radiusTemp,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(getCityName(),
                          style: kLocationCityTextStyle,
                        ),
                        Row(
                          children: [
                            getCityLottieIcon(),
                            Text(
                              "${getTemp().toStringAsFixed(0)}°",
                              style: kLocationNumberTextStyle,
                            ),
                          ],
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(getCityDescription(),
                          style: kContainerTitleTextStyle,
                        ),
                        Text(" . H:${getCityMaxTemp().toStringAsFixed(0)}° L:${getCityMinTemp().toStringAsFixed(0)}°",
                          style: kContainerTitleTextStyle,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        )
    );
  }
}
