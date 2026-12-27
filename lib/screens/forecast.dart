
import 'dart:convert';
import '../app data/hour_and_icon_data.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:weather_app_version_2/utilities/constants.dart';
import 'package:weather_app_version_2/utilities/customs.dart';
import '../app data/weather_forecast.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class Forecast extends StatefulWidget {
  const Forecast({super.key,required this.hourlyData,required this.weatherData});
  final dynamic hourlyData;
  final dynamic weatherData;

  @override
  State<Forecast> createState() => _ForecastState();
}

class _ForecastState extends State<Forecast> {
  @override
  void initState() {
    getDailyTemp();
    parseJsonData();
    getDayName();
    tonightTemp();
    super.initState();
  }
  double radius = 25;
  late int day1;
  late int day2;
  late int day3;
  late int day4;
  late int day5;
  late int day6;
  late int day7;
  late String main;
  late String desc;
  late int maximum;
  late TimeConversion timeConversion;
  late List<double> tonight;

  late String dateName;

  void parseJsonData(){
    main = jsonDecode(widget.weatherData)["weather"][0]["main"];
    desc = jsonDecode(widget.weatherData)["weather"][0]["description"];
  }
  
  void tonightTemp(){
    timeConversion = TimeConversion(hourlyData: widget.hourlyData);
    timeConversion.getHourlyData();
    tonight = timeConversion.tonight;
  }


  void getDailyTemp(){
    WeatherForecast forecast = WeatherForecast(sourceData: widget.hourlyData);
    forecast.getDailyTemp();
    day1 = forecast.day_1!.toInt();
    day2 = forecast.day_2!.toInt();
    day3 = forecast.day_3!.toInt();
    day4 = forecast.day_4!.toInt();
    day5 = forecast.day_5!.toInt();
    day6 = forecast.day_6!.toInt();
    day7 = forecast.day_7!.toInt();

    List<int> num = [day1,day2,day3,day4,day5,day6,day7];

    maximum = num.reduce(max);

  }

  void getDayName(){
    DateTime date = DateTime.now();
    dateName =DateFormat("EEEE").format(date);
  }


  int? touchedGroupIndex;

  BarTouchData get barTouchData => BarTouchData(
      enabled: true,
      handleBuiltInTouches: false,
      touchCallback: (event, response) {
        setState(() {
          final groupI = response?.spot?.touchedBarGroupIndex;
          if (event.isInterestedForInteractions && groupI != null) {
            touchedGroupIndex = groupI;
          } else {
            touchedGroupIndex = null;
          }
        });
      });

  Widget getTitles(double value, TitleMeta meta) {
    final style = kContainerTitleTextStyle;
    String text = switch (value.toInt()) {
      0 => 'Mon',
      1 => 'Tue',
      2 => 'Wed',
      3 => 'Thu',
      4 => 'Fri',
      5 => 'Sat',
      6 => 'Sun',
      _ => '',
    };
    return SideTitleWidget(
      meta: meta,
      space: 4,
      child: Text(text, style: style),
    );
  }

  FlTitlesData get titlesData => FlTitlesData(
    show: true,
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 30,
        getTitlesWidget: getTitles,
      ),
    ),
    leftTitles: const AxisTitles(
      sideTitles: SideTitles(showTitles: false),
    ),
    topTitles: const AxisTitles(
      sideTitles: SideTitles(showTitles: false),
    ),
    rightTitles: const AxisTitles(
      sideTitles: SideTitles(showTitles: false),
    ),
  );

  FlBorderData get borderData => FlBorderData(
    show: false,
  );

  LinearGradient get _barsGradient => LinearGradient(
    colors: [
      Colors.blue,
      Colors.cyan
    ],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  List<BarChartGroupData> get barGroups =>
      [day1, day2, day3, day4, day5, day6, day7].asMap().entries.map((entry) {
        int i = entry.key;
        int value = entry.value;
        final isTouched = i == touchedGroupIndex;
        return BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: value.toDouble(),
              width: 24,
              gradient: _barsGradient,
              label: BarChartRodLabel(
                text: "${value.toString()}°",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: "MonaSans",
                  fontSize: isTouched ? 40 : 16,
                ),
              ),
            ),
          ],
        );
      }).toList();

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
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Text("Forecast.",
                style: kTitleText,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: GlassContainer(
                    radius: radius,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("NEXT 7 DAYS",
                        style: kContainerTitleTextStyle,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        AspectRatio(
                          aspectRatio: 1.6,
                          child: BarChart(
                            duration: Duration(milliseconds: 100),
                            curve: Curves.easeOutQuad,
                            BarChartData(
                              barTouchData: barTouchData,
                              titlesData: titlesData,
                              borderData: borderData,
                              barGroups: barGroups,
                              gridData: const FlGridData(show: false),
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 39,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          width: double.infinity,
                          height: 3,
                          color: Colors.black.withValues(alpha: 0.05),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("WARMEST",
                            style: kContainerTitleTextStyle,
                            ),
                            Text("OUTLOOK",
                            style: kContainerTitleTextStyle,
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text("${maximum.toString()}°",
                                style: kSmallNumberStyle,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(dateName,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: "MonaSans",
                                  fontWeight: FontWeight.bold
                                ),
                                )
                              ],
                            ),
                            Text(main,
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily:"MonaSans",
                              color: Colors.purple,
                              fontWeight: FontWeight.bold
                            ),
                            ),
                          ],
                        )
                      ],
                    )
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: GlassContainer(
                  radius: radius,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          FaIcon(
                            FontAwesomeIcons.solidMoon,
                            size: 22,
                            color: Colors.deepPurpleAccent.withValues(alpha: 0.7),
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Tonight",
                              style: TextStyle(
                                fontFamily: "MonaSans",
                                fontSize: 16,
                                fontWeight: FontWeight.bold
                              ),
                              ),
                              Text(desc,
                                style: kContainerTitleTextStyle,
                              )

                            ],
                          ),
                        ],
                      ),
                      Text("${tonight[0].toStringAsFixed(0)}°",
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: "MonaSans",
                        fontWeight: FontWeight.bold,
                        color: Colors.black.withValues(alpha: 0.8)
                      ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
    );
  }
}
