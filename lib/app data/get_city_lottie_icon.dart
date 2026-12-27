import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class GetCityLottieIcon {


  LottieBuilder getCityIcon(int condition){
    if(condition >= 200 && condition <= 232){
      return Lottie.asset(
        'assets/animations/Weather-thunder.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(condition >= 300 && condition <= 321){
      return Lottie.asset(
        'assets/animations/drizzle.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(condition >= 500 && condition <= 531){
      return Lottie.asset(
        'assets/animations/Weather-Rainy.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(condition >= 600 && condition <= 622){
      return Lottie.asset(
        'assets/animations/Weather-snow.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(condition >= 701 && condition <= 781){
      return Lottie.asset(
        'assets/animations/clear sun.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(condition >= 800){
      return Lottie.asset(
        'assets/animations/clear sun.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    return Lottie.asset(
      'assets/animations/clear sun.json',
      height: 50,
      width: 50,
      fit:BoxFit.contain,
      //repeat: true,
    );
  }
}