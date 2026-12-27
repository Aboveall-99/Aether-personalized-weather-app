import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weather_app_version_2/screens/loading_screen.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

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
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        home: LoadingScreen(),
      )
  );
}