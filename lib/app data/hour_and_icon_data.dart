
import 'dart:convert';



class TimeConversion {

  TimeConversion({required this.hourlyData});

  dynamic hourlyData;
  List<dynamic> weatherIconCode = [];
  List<double> tonight = [];

  List<double> getHourlyData(){
    weatherIconCode.clear();

    Map<String,dynamic> data = jsonDecode(hourlyData);
    List<dynamic> temps = data["hourly"]["temperature_2m"];
    List<dynamic> timeData = data["hourly"]["time"];
    List<dynamic> weatherCode = data["hourly"]["weather_code"];


    List<double> hoursTime = [];



    final DateTime today = DateTime.now();

    for(int i = 0; i < timeData.length; i++){
      final DateTime entryDate = DateTime.parse(timeData[i]);

      final bool exactDay = today.year == entryDate.year && today.month == entryDate.month && today.day == entryDate.day;


      if(exactDay && entryDate.hour == today.hour){
        weatherIconCode.add(weatherCode[i]);
        hoursTime.add(temps[i]);
      }
      if (exactDay && entryDate.hour == 13){
        weatherIconCode.add(weatherCode[i]);
        hoursTime.add(temps[i]);
      }
      if (exactDay && entryDate.hour == 14){

        weatherIconCode.add(weatherCode[i]);
        hoursTime.add(temps[i]);
      }
      if (exactDay && entryDate.hour == 15){

        weatherIconCode.add(weatherCode[i]);
        hoursTime.add(temps[i]);
      }
      if (exactDay && entryDate.hour == 16){

        weatherIconCode.add(weatherCode[i]);
        hoursTime.add(temps[i]);
      }
      if(exactDay && entryDate.hour == 18){
        tonight.add(temps[i]);
      }

    }




    return hoursTime;
  }






}