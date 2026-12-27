

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:weather_app_version_2/main.dart';

class LocationDialog{



  void showDialog({required String locationDesc, required String locationMessage}){
    final context = navigatorKey.currentContext;
    if (context == null) return;
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.topSlide,
      headerAnimationLoop: false,
      title: locationMessage,
      desc: locationDesc,
      btnOkText: 'Enable',
      btnCancelText: 'Cancel',
      btnOkColor: Colors.blue.shade700,
      btnCancelColor: Colors.grey.shade400,
      btnCancelOnPress: () {
        debugPrint("Cancel pressed");
      },
      dialogBackgroundColor: Colors.blue.shade50,
      titleTextStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
      descTextStyle: const TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),
    ).show();
  }
}