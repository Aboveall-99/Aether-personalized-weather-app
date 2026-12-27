
class ApiData{



  bool isNightFromIconCode(String iconCode) {
    if(iconCode.endsWith('n') == true){
      return true;
    }
    else {
      return false;
    }

  }

  String isNightFromDate(){
    int time = DateTime.now().hour;
    if(time >= 6 && time < 12){
      return "morning";
    }
    else if(time >= 12 && time <= 17){
      return "afternoon";
    }
    else if (time > 17 && time < 22){
      return "evening";
    }
    else{
      return "night";
    }
  }
}