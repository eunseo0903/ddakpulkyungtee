import 'dart:async';

import 'package:ddakpulkyungtee/constants/image_constants.dart';
import 'package:ddakpulkyungtee/screens/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../constants/constants.dart';
import '../constants/utils.dart';
import '../models/UserModel.dart';
import '../models/VideoModel.dart';
import '../network/DioClient.dart';
import 'BottomNavScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() {
    // TODO: implement createState
    return _SplashScreen();
  }
}

class _SplashScreen extends State<SplashScreen> {

  Future<void> checkAutoLogin() async {
    AndroidOptions getAndroidOptions() => const AndroidOptions(
      encryptedSharedPreferences: true,
    );
    final storage = FlutterSecureStorage(aOptions: getAndroidOptions());
    String id = await storage.read(key: "id") ?? "";
    String password = await storage.read(key: "password") ?? "";

    if(id.isNotEmpty && password.isNotEmpty){
      Utils.showDialogWidget(context);
      var response = await DioClient.login(id, password);
      Constants.accessToken = response.data["accessToken"];
      var userResponse = await DioClient.getUserInfo();
      Constants.user = UserModel.fromJson(userResponse.data);
      var videoResponse = await DioClient.getTodayVideos();
      Constants.todayVideos = videoResponse.data["data"].map((json) => VideoModel.fromJson(json)).toList().cast<VideoModel>();
      Constants.videoHistories = await Utils.getVideoHistories();

      Get.offAll(const BottomNavScreen());
    }else{
      Get.offAll(const LoginScreen());
    }
  }

  @override
  void initState() {
    super.initState();
    checkAutoLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: Get.width*.2,
              height: Get.width*.2,
              child: Image.asset(ImageString.logo, fit: BoxFit.cover,),
            ),
          )
        ],
      ),
    );
  }
}