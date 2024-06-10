
import 'package:ddakpulkyungtee/components/appText.dart';
import 'package:ddakpulkyungtee/constants/constants.dart';
import 'package:ddakpulkyungtee/constants/image_constants.dart';
import 'package:ddakpulkyungtee/screens/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  State<UserProfileScreen> createState() {
    // TODO: implement createState
    return _UserProfileScreen();
  }
}

class _UserProfileScreen extends State<UserProfileScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Container(
                height: 36,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: (){
                          Get.back();
                        },
                        child: Icon(Icons.arrow_back_sharp, color: Colors.black, size: 24,),
                      ),
                    ),

                    Center(
                      child: AppText(
                        text: "Settings",
                        fontSize: 18,
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(height: 36,),

              Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.asset(ImageString.userInfo, width: 48, height: 48,),

                            SizedBox(width: 16,),

                            AppText(
                              text: "${Constants.user!.name}\n${Constants.user!.email}",
                              fontWeight: FontWeight.w400,
                            )
                          ],
                        ),

                        SizedBox(height: 24,),

                        Row(
                          children: [
                            Image.asset(ImageString.academy, width: 48, height: 48,),

                            SizedBox(width: 16,),

                            AppText(
                              text: "${Constants.user!.academyName}\n${Constants.user!.campusName}",
                              fontWeight: FontWeight.w400,
                            )
                          ],
                        ),

                        SizedBox(height: 24,),

                        Row(
                          children: [
                            Image.asset(ImageString.school, width: 48, height: 48,),

                            SizedBox(width: 16,),

                            AppText(
                              text: "${Constants.user!.schoolName}\n",
                              fontWeight: FontWeight.w400,
                            )
                          ],
                        ),

                        SizedBox(height: 24,),

                        Row(
                          children: [
                            Image.asset(ImageString.phone, width: 48, height: 48,),

                            SizedBox(width: 16,),

                            AppText(
                              text: "${Constants.user!.phoneNumber}\n${Constants.user!.parentPhoneNumber}",
                              fontWeight: FontWeight.w400,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
              ),

              GestureDetector(
                onTap: () async {
                  AndroidOptions _getAndroidOptions() => const AndroidOptions(
                    encryptedSharedPreferences: true,
                  );
                  final _storage = new FlutterSecureStorage(aOptions: _getAndroidOptions());
                  await _storage.write(key: "id",value: null);
                  await _storage.write(key: "password",value: null);
                  Constants.accessToken = null;
                  Constants.user = null;
                  Get.offAll(SplashScreen());
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                      color: Color(0xffE8EDF5),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Center(
                    child: AppText(
                      text: "Log out",
                      fontSize: 14,
                      color: Color(0xff0D141C),
                    ),
                  ),
                ),
              )

            ],
          ),
        ),
      )
    );
  }
}