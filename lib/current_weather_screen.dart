import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:convert';
import 'customs.dart';
import 'constants.dart';
import 'time_convertion.dart';
import 'current_period.dart';




class CurrentWeatherScreen extends StatefulWidget {
  const CurrentWeatherScreen({super.key,required this.weatherData,required this.hourlyWeatherData});

  final dynamic weatherData;
  final dynamic hourlyWeatherData;

  @override
  State<CurrentWeatherScreen> createState() => _CurrentWeatherScreenState();
}

class _CurrentWeatherScreenState extends State<CurrentWeatherScreen> {



  @override
  Widget build(BuildContext context) {


    var weatherData =  widget.weatherData;
    var hourlyWeatherData = widget.hourlyWeatherData;
    final weather = SingleWeatherProcessor();
    weather.parseJson(hourlyWeatherData);

    dynamic currentWeatherDayIcon = SunIconGradient();
    dynamic currentWeatherNightIcon = Icon(
      weather.currentIcon,
      color: weather.currentIconColor,
      size: 90,
    );


    String timeLabel1PM = weather.afternoon1PM.formattedHour;
    double tempAt1PM   = weather.afternoon1PM.temperature;

    String timeLabel2PM = weather.afternoon2PM.formattedHour;
    double tempAt2PM   = weather.afternoon2PM.temperature;

    String timeLabel3PM = weather.afternoon3PM.formattedHour;
    double tempAt3PM   = weather.afternoon3PM.temperature;

    String timeLabel4PM = weather.afternoon4PM.formattedHour;
    double tempAt4PM   = weather.afternoon4PM.temperature;


    IconData iconNow = weather.currentIcon;
    IconData icon1 = weather.afternoon1PMIcon;
    IconData icon2 = weather.afternoon2PMIcon;
    IconData icon3 = weather.afternoon3PMIcon;
    IconData icon4 = weather.afternoon4PMIcon;



  var icon = jsonDecode(weatherData)["weather"][0]["icon"];
    var cityName = jsonDecode(weatherData)["name"];
    var temp = jsonDecode(weatherData)["main"]["temp"];
    var weatherText = jsonDecode(weatherData)["weather"][0]["main"];
    var feelsLike = jsonDecode(weatherData)["main"]["feels_like"];
    var tempMin = jsonDecode(weatherData)["main"]["temp_min"];
    var tempMax = jsonDecode(weatherData)["main"]["temp_max"];
    var conditionMessage = jsonDecode(weatherData)["weather"][0]["description"];


    dynamic currentWeatherIcon;
    dynamic period = ApiData().isNightFromIconCode(icon);

    if(period == true){
      currentWeatherIcon = currentWeatherNightIcon;
    }
    else if(period == false){
      currentWeatherIcon = currentWeatherDayIcon;
    }




    return Scaffold(
      backgroundColor: Color.fromRGBO(208, 231, 246, 1),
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

                    LocationIcon()
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Text("Good Morning,",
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
              GlassContainer(
                radius: 15,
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
              SizedBox(
                height: 20,
              ),
              GlassContainer(
                radius: 15,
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
                          Text(timeLabel1PM,
                          style: kContainerTitleTextStyle,),
                          Text(timeLabel2PM,
                          style: kContainerTitleTextStyle,),
                          Text(timeLabel3PM,
                          style: kContainerTitleTextStyle,),
                          Text(timeLabel4PM,
                          style: kContainerTitleTextStyle,),

                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(iconNow, color: weather.currentIconColor),
                          Icon(icon1, color: weather.afternoon1PMIconColor),
                          Icon(icon2, color: weather.afternoon2PMIconColor),
                          Icon(icon3, color: weather.afternoon3PMIconColor),
                          Icon(icon4, color: weather.afternoon4PMIconColor),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${temp.toStringAsFixed(0)}°",style: kSmallNumberStyle,),
                          Text("${tempAt1PM.toStringAsFixed(0)}°",style: kSmallNumberStyle,),
                          Text("${tempAt2PM.toStringAsFixed(0)}°",style: kSmallNumberStyle,),
                          Text("${tempAt3PM.toStringAsFixed(0)}°",style: kSmallNumberStyle,),
                          Text("${tempAt4PM.toStringAsFixed(0)}°",style: kSmallNumberStyle,)
                        ],
                      )
                    ],
                  )
              ),
              SizedBox(
                height: 220,
              ),
              GlassContainer(
                radius: 25,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    NavigatorButton(
                      child: Icon(
                          Icons.home_filled
                      ),
                    ),
                    NavigatorButton(
                      child: Icon(
                          Icons.signal_cellular_alt
                      ),
                    ),
                    NavigatorButton(
                        child: Icon(
                            Icons.favorite_border
                        ),
                    ),
                    NavigatorButton(
                        child: FaIcon(
                            FontAwesomeIcons.user
                        )
                    )
                  ],
                ),
              )

            ],
          ),
        )
    );
  }
}






