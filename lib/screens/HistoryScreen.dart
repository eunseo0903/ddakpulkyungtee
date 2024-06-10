
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../components/appText.dart';
import '../constants/constants.dart';
import '../constants/utils.dart';
import '../network/DioClient.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() {
    // TODO: implement createState
    return _HistoryScreen();
  }
}

class _HistoryScreen extends State<HistoryScreen> {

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
          margin: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 18,),

              AppText(
                text: "History",
                fontSize: 24,
              ),

              Expanded(
                  child: Constants.videoHistories.isNotEmpty ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: Constants.videoHistories.length,
                      padding: EdgeInsets.only(top: 24),
                      itemBuilder: (context, index){
                        return GestureDetector(
                          onTap: (){
                            Utils.saveHistory(Constants.videoHistories[index]);
                            DioClient.patchVideoViewCounts(Constants.videoHistories[index].id);
                            Utils.urlLaunch(Constants.videoHistories[index].url);
                          },
                          child: Container(
                            color: Colors.transparent,
                            margin: EdgeInsets.only(bottom: 36),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: Get.width*0.25,
                                      height: Get.width*0.25*0.56,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(Constants.videoHistories[index].thumbnail, width: Get.width*0235,height: Get.width*0.25*0.56, fit: BoxFit.cover,),
                                        // child: Image.network('https://img.youtube.com/vi/6cwnBBAVIwE/0.jpg', width: Get.width*0235,height: Get.width*0.25*0.56, fit: BoxFit.cover,),
                                      ),
                                    ),

                                    SizedBox(width: 16,),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          AppText(
                                            text: Constants.videoHistories[index].title,
                                            // text: "수학의 정석 1강, 교집합과 등비수열 강의",
                                            height: 1.2,
                                            maxLine: 2,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff121417),
                                          ),

                                          AppText(
                                            text: Constants.videoHistories[index].lectureName,
                                            // text: "채심반 가나다 선생님",
                                            fontSize: 14,
                                            height: 1.2,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff637587),
                                          ),
                                        ],
                                      ),
                                    ),


                                  ],
                                ),

                                SizedBox(height: 5,),

                                AppText(
                                  text: Constants.videoHistories[index].updatedAt,
                                  // text: "채심반 가나다 선생님",
                                  fontSize: 14,
                                  height: 1.2,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff637587),
                                ),
                              ],
                            )
                          ),
                        );
                      }
                  ) : Center(
                    child: AppText(
                      text: "강의 History가 없습니다.",
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff4A789C),
                    ),
                  )
              )
            ],
          )
      ),
    );
  }
}