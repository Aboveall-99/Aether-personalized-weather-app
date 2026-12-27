

class ComfortIndex {


  ComfortIndex({required this.feelsLike});

  final _optimalIndex = 21.0;
  double feelsLike;

  double getComfortIndex(){
    double cIndex = (100 - (feelsLike - _optimalIndex));
    if(cIndex <= 100){
      return cIndex;
    }
    else{
      return 100;
    }

  }

  String getComfortIndexMessage(){
    double index = getComfortIndex();

    if(index >= 0 && index <= 14){
      return "Dangerous conditions — avoid prolonged exposure.";
    }
    else if(index >= 15 && index <= 34){
      return "High thermal stress — limit outdoor activity and rest often.";
    }
    else if(index >= 35 && index <= 54){
      return "Noticeable discomfort — take precautions to stay safe.";
    }
    else if(index >= 55 && index <= 74){
      return "Slight thermal stress — manageable with light adjustments.";
    }
    else if(index >= 75 && index <= 89){
      return "Pleasant and easy on the body — minimal discomfort.";
    }
    else{
      return "Excellent — a great day to be outside";
    }

  }


}