import 'dart:convert';
import 'dart:math';


class WeatherForecast {


  WeatherForecast({required this.sourceData});

  dynamic sourceData;

  double? day_1;
  double? day_2;
  double? day_3;
  double? day_4;
  double? day_5;
  double? day_6;
  double? day_7;





  List<double>? getDailyTemp(){
    Map<String,dynamic> source = jsonDecode(sourceData);
    List<dynamic> time = source["hourly"]["time"];
    List<dynamic> temps = source["hourly"]["temperature_2m"];

    //Days
    List<double>day1 = [];
    List<double>day2 = [];
    List<double>day3 = [];
    List<double>day4 = [];
    List<double>day5 = [];
    List<double>day6 = [];
    List<double>day7 = [];

    int dayNum = 0;
    for(int i = 0; i < time.length; i++){

      DateTime days = DateTime.now().add(Duration(days: dayNum));
      var apiTime  =  DateTime.parse(time[i]);
      if(i > 0 && DateTime.parse(time[i]).day != DateTime.parse(time[i-1]).day){
        dayNum++;
      }
      var indexTime = time.indexOf(time[i]);
      final bool exactDay = apiTime.day ==  days.day && apiTime.month == days.month && apiTime.year == days.year && apiTime.hour >= 1 ;
      if(exactDay && dayNum == 0){
        day1.add(temps[indexTime]);
      }
      if(exactDay && dayNum == 1){
        day2.add(temps[indexTime]);
      }
      if(exactDay && dayNum == 2){
        day3.add(temps[indexTime]);

      }
      if(exactDay && dayNum == 3){
        day4.add(temps[indexTime]);
      }
      if(exactDay && dayNum == 4){
        day5.add(temps[indexTime]);

      }
      if(exactDay && dayNum == 5){
        day6.add(temps[indexTime]);
      }
      if(exactDay && dayNum == 6){
        day7.add(temps[indexTime]);
      }


    }
    day_1 =day1.reduce(max);
    day_2 =day2.reduce(max);
    day_3 =day3.reduce(max);
    day_4 =day4.reduce(max);
    day_5 =day5.reduce(max);
    day_6 =day6.reduce(max);
    day_7 =day7.reduce(max);
    return null;
  }

}