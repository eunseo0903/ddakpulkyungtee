
import 'package:ddakpulkyungtee/components/appText.dart';
import 'package:ddakpulkyungtee/constants/utils.dart';
import 'package:ddakpulkyungtee/network/DioClient.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    // TODO: implement createState
    return _HomeScreen();
  }
}

class _HomeScreen extends State<HomeScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 18,),

              AppText(
                text: "오늘의 강의",
                fontSize: 24,
              ),

              Expanded(
                  child: Constants.todayVideos.isNotEmpty ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: Constants.todayVideos.length,
                      padding: const EdgeInsets.only(top: 24),
                      itemBuilder: (context, index){
                        return GestureDetector(
                          onTap: (){
                            Utils.saveHistory(Constants.todayVideos[index]);
                            DioClient.patchVideoViewCounts(Constants.todayVideos[index].id);
                            Utils.urlLaunch(Constants.todayVideos[index].url);
                          },
                          child: Container(
                            color: Colors.transparent,
                            margin: const EdgeInsets.only(bottom: 36),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AppText(
                                        text: Constants.todayVideos[index].title,
                                        height: 1.2,
                                        maxLine: 2,
                                      ),

                                      AppText(
                                        text: Constants.todayVideos[index].lectureName,
                                        fontSize: 14,
                                        height: 1.2,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xff4A789C),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 16,),

                                SizedBox(
                                  width: Get.width*0.35,
                                  height: Get.width*0.35*0.73,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(Constants.todayVideos[index].thumbnail, width: Get.width*0.35,height: Get.width*0.35*0.73, fit: BoxFit.cover,),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }
                  ) : Center(
                    child: AppText(
                      text: "오늘의 강의가 없습니다.",
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff4A789C),
                    ),
                  )
              )
            ],
          )
      ),
    );
  }
}