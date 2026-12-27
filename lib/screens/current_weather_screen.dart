
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:convert';
import '../utilities/customs.dart';
import '../utilities/constants.dart';
import '../app data/hour_and_icon_data.dart';
import '../utilities/current_period.dart';
import 'package:lottie/lottie.dart';
import '../app data/get_lottie_icon.dart';





class CurrentWeatherScreen extends StatefulWidget {
  const CurrentWeatherScreen({super.key,required this.weatherData,required this.hourlyWeather});

  final dynamic weatherData;
  final dynamic hourlyWeather;

  @override
  State<CurrentWeatherScreen> createState() => _CurrentWeatherScreenState();
}

class _CurrentWeatherScreenState extends State<CurrentWeatherScreen> {

  late TimeConversion hour;
  late ApiData apiData;
  List<double> hourlyTemps = [];
  List<dynamic> iconCode = [];

  late Map<String ,dynamic>decodedWeather;
  late String icon;
  late String cityName;
  late double temp;
  late String weatherText;
  late double feelsLike;
  late double tempMin;
  late double tempMax;
  late String conditionMessage;
  dynamic currentWeatherIcon;

  late String timeMessage;

  dynamic weatherData;
  dynamic hourlyWeatherData;
  late double tempAt1PM;
  late double tempAt2PM;
  late double tempAt3PM;
  late double tempAt4PM;
  double radius = 25;


  List<LottieBuilder> lottieImages =[];

  @override
  void initState() {

  updateWeather();
  getUIData();
  getLottieAssets();
  super.initState();
  }

  void updateWeather(){
    weatherData =  widget.weatherData;
    hourlyWeatherData = widget.hourlyWeather;
    hour = TimeConversion(hourlyData: hourlyWeatherData);

    hourlyTemps = hour.getHourlyData();
    iconCode = hour.weatherIconCode;

    tempAt1PM = hourlyTemps.isNotEmpty? hourlyTemps[0]:0.0;
    tempAt2PM = hourlyTemps.length > 1? hourlyTemps[1]:0.0;
    tempAt3PM = hourlyTemps.length > 2? hourlyTemps[2]:0.0;
    tempAt4PM = hourlyTemps.length > 3? hourlyTemps[3]:0.0;
  }

  void getUIData(){
    decodedWeather = jsonDecode(weatherData);
    icon = decodedWeather["weather"][0]["icon"];
    cityName = decodedWeather["name"];
    temp = decodedWeather["main"]["temp"];
    weatherText = decodedWeather["weather"][0]["main"];
    feelsLike = decodedWeather["main"]["feels_like"];
    tempMin = decodedWeather["main"]["temp_min"];
    tempMax = decodedWeather["main"]["temp_max"];
    conditionMessage = decodedWeather["weather"][0]["description"];



    dynamic currentWeatherDayIcon = SunIconGradient();

    dynamic currentWeatherNightIcon = FaIcon(
      FontAwesomeIcons.solidMoon,
      size: 80,
      color: Colors.blueGrey,
    );

    ApiData apiData = ApiData();
    dynamic period = apiData.isNightFromIconCode(icon);

    if(period == true){
      currentWeatherIcon = currentWeatherNightIcon;
    }
    else if(period == false){
      currentWeatherIcon = currentWeatherDayIcon;
    }




    String periodMessage = apiData.isNightFromDate();
    if(periodMessage == "night"){
      timeMessage = "Good Night";
    }
    else if(periodMessage == "morning"){
      timeMessage = "Good Morning";
    }
    else if(periodMessage == "afternoon"){
      timeMessage = "Good Afternoon";
    }
    else if(periodMessage == "evening"){
      timeMessage = "Good Evening";
    }
  }



  void getLottieAssets(){
    lottieImages.clear();
    for(int i = 0; i < iconCode.length; i++){
      int weatherCode = iconCode[i];
      LottieBuilder lottieIcons = GetLottieIcon().getLottieIcon(weatherCode);
      lottieImages.add(lottieIcons);
    }
  }






  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: Colors.transparent,
        body:
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Aether.",
                      style: TextStyle(
                          fontSize: 20,
                          fontFamily: "MonaSans",
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        print("clicked");
                        updateWeather();
                        getUIData();
                        getLottieAssets();
                      },
                      child: LocationIcon(),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Text("$timeMessage,",
                    style: kTitleText
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Text("$cityName.",
                  style: kCityText,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: GlassContainer(
                  radius: radius,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("RIGHT NOW",
                        style: kContainerTitleTextStyle,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${temp.toStringAsFixed(0)}°",
                              style: kBigNumberStyle
                          ),
                          currentWeatherIcon

                        ],
                      ),
                      Text("Mostly $weatherText",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: "MonaSans"
                        ),
                      ),
                      SizedBox(
                        height: 13,
                      ),
                      Container(
                        width: double.infinity,
                        height: 3,
                        color: Colors.black.withValues(alpha: 0.05),
                      ),
                      Text("Feels like ${feelsLike.toStringAsFixed(0)}°· H:${tempMax.toStringAsFixed(0)}° L:${tempMin.toStringAsFixed(0)}° · $conditionMessage",
                        style: kContainerTitleTextStyle,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: GlassContainer(
                    radius: radius,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Hourly",
                          style: kContainerTitleTextStyle,
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Now",
                              style: kContainerTitleTextStyle,),
                            Text("1 PM",
                              style: kContainerTitleTextStyle,),
                            Text("2 PM",
                              style: kContainerTitleTextStyle,),
                            Text("3 PM",
                              style: kContainerTitleTextStyle,),
                            Text("4 PM",
                              style: kContainerTitleTextStyle,),

                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            lottieImages[0],
                            lottieImages[1],
                            lottieImages[2],
                            lottieImages[3],
                            lottieImages[4],
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("${temp.toStringAsFixed(0)}°",
                              style: kSmallNumberStyle,
                            ),
                            Text("${tempAt1PM.toStringAsFixed(0)}°",
                              style: kSmallNumberStyle,
                            ),
                            Text("${tempAt2PM.toStringAsFixed(0)}°",
                              style: kSmallNumberStyle,
                            ),
                            Text("${tempAt3PM.toStringAsFixed(0)}°",
                              style: kSmallNumberStyle,
                            ),
                            Text("${tempAt4PM.toStringAsFixed(0)}°",
                              style: kSmallNumberStyle,
                            )
                          ],
                        ),

                      ],
                    ),

                ),
              ),
            ],
          ),
        ),
    );
  }
}








