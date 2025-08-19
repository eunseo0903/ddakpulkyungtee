import 'package:ddakpulkyungtee/constants/constant_string.dart';
import 'package:ddakpulkyungtee/constants/utils.dart';
import 'package:ddakpulkyungtee/network/DioClient.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../components/appText.dart';
import '../components/appTextField.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() {
    return _SignUpScreen();
  }
}

class _SignUpScreen extends State<SignUpScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController schoolController = TextEditingController();
  TextEditingController academyController = TextEditingController();
  TextEditingController campusController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController parentPhoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 18),
            Container(
              margin: const EdgeInsets.only(left: 16),
              child: AppText(
                text: "회원 가입",
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 18),
                          const Text.rich(
                            TextSpan(
                              text: "이름",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 홍길동)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "학생 이름을 입력해주세요",
                            textController: nameController,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "학교",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 옥빛고/의여고)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "학교 이름을 입력해주세요",
                            textController: schoolController,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "학원",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 체심반)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "학원 이름을 입력해주세요",
                            textController: academyController,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "캠퍼스",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 민락)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "소속 캠퍼스를 입력해주세요",
                            textController: campusController,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "학생 전화번호(ID)",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 01012345678)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "학생 전화번호(ID)를 입력해주세요",
                            textController: phoneController,
                            keyBoardType: TextInputType.number,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "학부모 전화번호",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "(예 : 01012345678)",
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "학부모 전화번호를 입력해주세요",
                            textController: parentPhoneController,
                            keyBoardType: TextInputType.number,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "Password",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "Password를 입력해주세요",
                            textController: passwordController,
                            obscureText: true,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 24),
                          const Text.rich(
                            TextSpan(
                              text: "이메일",
                              style: TextStyle(
                                color: Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24,),

                          const Text.rich(
                            TextSpan(
                              text: "Password 확인",
                              style: TextStyle(
                                color:Color(0xff0d141c),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: ConstantString.lexend,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12,),

                          AppTextField(
                            hintText: "Password를 다시 입력해주세요",
                            textController: confirmPasswordController,
                            obscureText: true,
                            maxLines: 1,
                          ),

                          const SizedBox(height: 12),
                          AppTextField(
                            hintText: "이메일을 입력해주세요",
                            textController: emailController,
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () async {
                if (nameController.text.isEmpty) {
                  Utils.showToast("이름을 입력해 주세요");
                  return;
                } else if (schoolController.text.isEmpty) {
                  Utils.showToast("소속 학교를 입력해 주세요");
                  return;
                } else if (academyController.text.isEmpty) {
                  Utils.showToast("학원 이름을 입력해 주세요");
                  return;
                } else if (campusController.text.isEmpty) {
                  Utils.showToast("소속 캠퍼스를 입력해 주세요");
                  return;
                } else if (phoneController.text.isEmpty) {
                  Utils.showToast("학생 전화번호를 입력해 주세요");
                  return;
                } else if (parentPhoneController.text.isEmpty) {
                  Utils.showToast("학부모 전화번호를 입력해 주세요");
                  return;
                } else if (passwordController.text.isEmpty) {
                  Utils.showToast("비밀번호를 입력해 주세요");
                  return;
                } else if (confirmPasswordController.text.isEmpty) {
                  Utils.showToast("비밀번호 확인을 입력해 주세요");
                  return;
                } else if (emailController.text.isEmpty) {
                  Utils.showToast("이메일을 입력해 주세요");
                  return;
                }
                else if (confirmPasswordController.text.trim() != passwordController.text.trim()) {
                  Utils.showToast("비밀번호가 일치하지 않습니다");
                  return;
                }

                Utils.showDialogWidget(context);

                var response = await DioClient.signup(
                  nameController.text,
                  schoolController.text,
                  academyController.text,
                  campusController.text,
                  phoneController.text,
                  parentPhoneController.text,
                  passwordController.text,
                  emailController.text,
                );

                print(response);
                Get.back();
                Utils.showToast("회원가입이 완료되었습니다.");
                Get.back();
              },
              child: Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xff0d7df2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: AppText(
                    text: "회원 가입",
                    color: const Color(0xfff7fafc),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
