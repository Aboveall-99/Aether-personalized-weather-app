import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:weather_app_version_2/utilities/constants.dart';
import '../utilities/customs.dart';
import '../app data/comfort_index.dart';


class ComfortIndexScreen extends StatefulWidget {
  const ComfortIndexScreen({super.key, required this.weatherData,required this.meteoWeatherData});

  final dynamic weatherData;
  final dynamic meteoWeatherData;

  @override
  State<ComfortIndexScreen> createState() => _ComfortIndexScreenState();
}

class _ComfortIndexScreenState extends State<ComfortIndexScreen> {

  @override
  void initState() {
    getComfortData();
    getHumidityMessage();
    getWindSpeedMessage();
    getPressure();
    super.initState();
  }

  late dynamic decodedWeather;
  late double feelsLike;
  late int humidity;
  late String humidityMessage;

  late int pressure;
  late String pressureMessage;

  late double windSpeed;
  late String windSpeedMessage;
  late double comfortIndex;
  late String comfortMessage;
  late DateTime localSunrise;
  late DateTime localSunset;
  double radius = 25;

  void getComfortData(){
    decodedWeather = jsonDecode(widget.weatherData);
    feelsLike = decodedWeather["main"]["feels_like"];
    humidity = decodedWeather["main"]["humidity"];
    windSpeed = (decodedWeather["wind"]["speed"]) * 2.23694;
    var sunrise = decodedWeather["sys"]["sunrise"];
    var sunset = decodedWeather["sys"]["sunset"];
    pressure = decodedWeather["main"]["pressure"];
    int timezoneOffsetSeconds = decodedWeather["timezone"];
    localSunrise = DateTime.fromMillisecondsSinceEpoch(
      (sunrise + timezoneOffsetSeconds) * 1000,
      isUtc: true,
    );
    localSunset = DateTime.fromMillisecondsSinceEpoch(
      (sunset + timezoneOffsetSeconds) * 1000,
      isUtc: true,
    );


    ComfortIndex index = ComfortIndex(feelsLike: feelsLike);

    comfortIndex = index.getComfortIndex();
    comfortMessage = index.getComfortIndexMessage();

  }
  void getHumidityMessage(){

    if(humidity >= 0 && humidity <= 20){
      humidityMessage = "Dry";
    }
    else if(humidity >= 21 && humidity <= 40){
      humidityMessage = "Comfortable";
    }
    else if(humidity >= 41 && humidity <= 60){
      humidityMessage = "Humid";
    }
    else if(humidity >= 61 && humidity <= 80){
      humidityMessage = "Moist";
    }
    else{
      humidityMessage = "Damp";
    }

  }
  void getWindSpeedMessage(){

    if(windSpeed >= 0 && windSpeed <= 6){
      windSpeedMessage = "Calm Air";
    }
    else if(windSpeed >= 6 && windSpeed <= 11){
      windSpeedMessage = "Light Breeze";
    }
    else if(windSpeed >= 11 && windSpeed <= 19){
      windSpeedMessage = "Moderate Breeze";
    }
    else if(windSpeed >= 19 && windSpeed <= 28){
      windSpeedMessage = "Strong Breeze";
    }
    else if(windSpeed >= 28 && windSpeed <= 38){
      windSpeedMessage = "High Wind";
    }
    else{
      windSpeedMessage = "Gale Force";
    }

  }
  void getPressure(){

    if(pressure < 1009){
      pressureMessage = "Low";
    }
    else if(pressure >= 1009 && pressure <= 1023){
      pressureMessage = "Normal";
    }
    else if(pressure > 1023){
      pressureMessage = "High";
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
                child: Text("Today.",
                  style: kTitleText,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: GlassContainer(
                  radius: radius,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("COMFORT INDEX",
                        style: kContainerTitleTextStyle,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text( comfortIndex.toStringAsFixed(0),
                            style: kBigNumberStyle,
                          ),
                          Text("/100",
                            style: kContainerNumberStyle,
                          )
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: SliderTheme(
                          data: SliderThemeData(
                            thumbShape: NoThumbShape(),
                            activeTrackColor: Color.fromRGBO(88, 184, 229, 1),
                            trackHeight: 8
                          ),
                          child: Slider(
                              value: comfortIndex,
                              min: 0,
                              max: 100,
                              onChanged: (double value){
                                setState(() {
                                  value = comfortIndex;
                                });
                              }
                          ),
                        ),
                      ),
                      Text(comfortMessage,
                        style: kComfortIndexTextStyle,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: GlassContainer(
                          radius: radius,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("HUMIDITY",
                                    style: kContainerTitleTextStyle,
                                  ),
                                  Icon(
                                    Icons.water_drop_outlined,
                                    size: 19,
                                    color: Colors.blue,
                                  )
                                ],
                              ),
                              Text(NumberFormat.percentPattern().format(humidity/100),
                              style: kMediumNumberstyle,
                              ),
                              Text(humidityMessage,
                                style: kHWTextStyle
                              )
                            ],
                          )
                      ),
                    ),
                    Expanded(
                      child: GlassContainer(
                          radius: radius,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("WIND",
                                    style: kContainerTitleTextStyle,
                                  ),
                                  Icon(
                                    Icons.air_outlined,
                                    size: 19,
                                    color: Colors.blue,
                                  )
                                ],
                              ),
                              Text("${windSpeed.toStringAsFixed(0)} mph",
                              style: kWindStyleText,
                              ),
                              Text(
                                windSpeedMessage,
                                style: kHWTextStyle,
                              )
                            ],
                          )
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: GlassContainer(
                        radius: radius,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Sunrise",
                              style:kSunriseAndSunsetTextStyle
                            ),
                            Text(DateFormat("h:mm a").format(localSunrise),
                            style: kTimeStyle,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: GlassContainer(
                        radius: radius,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Sunset",
                            style: kSunriseAndSunsetTextStyle,
                            ),
                            Text(DateFormat("h:mm a").format(localSunset),
                              style: kTimeStyle,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: GlassContainer(
                        radius: radius,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Pres(hPa)",
                              style: kSunriseAndSunsetTextStyle,
                            ),
                            Text(pressureMessage,
                              style: kTimeStyle,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        )
    );
  }
}



