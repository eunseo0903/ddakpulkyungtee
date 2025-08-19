
import 'package:ddakpulkyungtee/components/appText.dart';
import 'package:ddakpulkyungtee/components/appTextField.dart';
import 'package:ddakpulkyungtee/models/UserModel.dart';
import 'package:ddakpulkyungtee/models/VideoModel.dart';
import 'package:ddakpulkyungtee/network/DioClient.dart';
import 'package:ddakpulkyungtee/screens/BottomNavScreen.dart';
import 'package:ddakpulkyungtee/screens/SignUpScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../constants/image_constants.dart';
import '../constants/constants.dart';
import '../constants/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    // TODO: implement createState
    return _LoginScreen();
  }
}

class _LoginScreen extends State<LoginScreen> {

  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      SizedBox(height: Get.height*0.08,),

                      SizedBox(
                        width: Get.width*.5,
                        height: Get.width*.5,
                        child: Image.asset(ImageString.logo, fit: BoxFit.cover,),
                      ),

                      SizedBox(height: Get.height*0.08,),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                                text: "전화번호(ID)"
                            ),

                            const SizedBox(height: 12,),

                            AppTextField(
                              hintText: "전화번호(ID)",
                              textController: phoneController,
                              keyBoardType: TextInputType.number,
                            ),

                            const SizedBox(height: 36,),

                            AppText(
                                text: "Password"
                            ),

                            const SizedBox(height: 12,),

                            AppTextField(
                              hintText: "Password",
                              textController: passwordController,
                              obscureText: true,
                              maxLines: 1,
                            ),
                            const SizedBox(height: 12,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    Get.to(const SignUpScreen());
                                  },
                                  child: AppText(
                                    text: "회원가입",
                                    color: const Color(0xff4a709c),
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
            ),

            GestureDetector(
              onTap: () async {
                print("딱풀경태 ㅎㅎ");
                if(phoneController.text.isEmpty){
                  Utils.showToast("전화번호(ID)를 입력해 주세요");
                  return;
                }else if(passwordController.text.isEmpty){
                  Utils.showToast("비밀번호를 입력해 주세요");
                  return;
                }
                Utils.showDialogWidget(context);
                try{
                  var response = await DioClient.login(phoneController.text, passwordController.text);
                  print("딱풀경태 response $response");
                  Constants.accessToken = response.data["accessToken"];
                  var userResponse = await DioClient.getUserInfo();
                  print("딱풀경태 userresponse $userResponse");
                  Constants.user = UserModel.fromJson(userResponse.data);
                  var videoResponse = await DioClient.getTodayVideos();
                  print("딱풀경태 videoresponse $videoResponse");
                  Constants.todayVideos = videoResponse.data["data"].map((json) => VideoModel.fromJson(json)).toList().cast<VideoModel>();
                  Constants.videoHistories = await Utils.getVideoHistories();

                  AndroidOptions getAndroidOptions() => const AndroidOptions(
                    encryptedSharedPreferences: true,
                  );
                  final storage = FlutterSecureStorage(aOptions: getAndroidOptions());
                  await storage.write(key: "id",value: phoneController.text);
                  await storage.write(key: "password",value: passwordController.text);
                  Get.offAll(const BottomNavScreen());
                }catch (e) {
                  Get.back();
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                    color: const Color(0xff0d7df2),
                    borderRadius: BorderRadius.circular(12)
                ),
                child: Center(
                  child: AppText(
                    text: "Log in",
                    color: const Color(0xfff7fafc),
                  ),
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}