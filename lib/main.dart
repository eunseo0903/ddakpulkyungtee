import 'dart:io';

import 'package:ddakpulkyungtee/screens/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'constants/color_constants.dart';
import 'constants/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent));



  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Replace with your desired color
      statusBarBrightness: Platform.isIOS ? Brightness.light : Brightness.dark,
      statusBarIconBrightness: Platform.isIOS ? Brightness.light : Brightness.dark
  ));

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  await initializeDateFormatting('ko-KR', '');
  await Constants.fetchVideoHistoryModels();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '딱풀경티',
      debugShowCheckedModeBanner: false,
      themeMode: Platform.isIOS ? ThemeMode.light : ThemeMode.dark,
      darkTheme: ThemeData(
          brightness: Platform.isIOS ? Brightness.light : Brightness.dark),
      builder: (context, child) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(
              textScaleFactor: 1.0
          ), child: child!),
      home: MediaQuery(
        child: SplashScreen(),
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      ),
    );
  }
}
