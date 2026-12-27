

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class GetLottieIcon {


  LottieBuilder getLottieIcon(int weatherCode){

    if(weatherCode == 0){
      return Lottie.asset(
        'assets/animations/clear sun.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 1 && weatherCode <= 3){
      return Lottie.asset(
        'assets/animations/clear sun.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 45 && weatherCode <= 48){
      return Lottie.asset(
        'assets/animations/Weather-mist.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 51 && weatherCode <= 67){
      return Lottie.asset(
        'assets/animations/drizzle.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 71 && weatherCode <= 77){
      return Lottie.asset(
        'assets/animations/Weather-snow.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 80 && weatherCode <= 82){
      return Lottie.asset(
        'assets/animations/Weather-Rainy.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }
    else if(weatherCode >= 95 && weatherCode <= 99){
      return Lottie.asset(
        'assets/animations/Weather-thunder.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }

    else{
      return Lottie.asset(
        'assets/animations/Weather-thunder.json',
        height: 50,
        width: 50,
        fit:BoxFit.contain,
        //repeat: true,
      );
    }

  }
}