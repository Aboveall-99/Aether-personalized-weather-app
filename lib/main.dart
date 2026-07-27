import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weather_app_version_2/loading_screen.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(
      MaterialApp(
        theme:ThemeData(
          textTheme: TextTheme(
            bodyMedium: TextStyle(
              color: Colors.black,
            )
          )
        ),
        debugShowCheckedModeBanner: false,
        home: LoadingScreen(),
      )
  );
}