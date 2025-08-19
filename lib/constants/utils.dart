import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/VideoModel.dart';
import 'color_constants.dart';
import 'constants.dart';
import 'package:url_launcher/url_launcher.dart';


class Utils {
  static AndroidOptions _getAndroidOptions() => const AndroidOptions(
    encryptedSharedPreferences: true,
  );
  static final _storage = new FlutterSecureStorage(aOptions: _getAndroidOptions());

  // 오토 로그인 여부
  static Future<bool> isAutoLogin() async {
    String? isAutoLogin = await _storage.read(key: "isAutoLogin");
    if(isAutoLogin == null || isAutoLogin! == "false") {
      return false;
    }else{
      return true;
    }
  }

  static int bytesToInteger(List<int> byteArray) {
    // Python 에서는 temp +="{},".format(int.from_bytes(ba[pos:pos+3],'big',signed=True)); //big 형식으로 처리
    // 해당
    // int 3자리 ex  7f ff ff -> 0111 1111  1111 1111  1111 1111    0으로 시작 하는 + 값
    // int 2자리 ex  fd c5    -> 1111 1101  1100 0101               1로 시작하기 때문에 0000 0010 0011 1010 + 1 값인 -571  - 값
    int value = 0;
    if(byteArray.length == 3){
      value += byteArray[0] << 16;
      value += byteArray[1] << 8;
      value += byteArray[2];
      value = value.toSigned(24);
    }else if(byteArray.length == 2){
      value += byteArray[0] << 8;
      value += byteArray[1];
      value = value.toSigned(16);
    }else if(byteArray.length == 6){
      value += byteArray[0] << 40;
      value += byteArray[1] << 32;
      value += byteArray[2] << 24;
      value += byteArray[3] << 16;
      value += byteArray[4] << 8;
      value += byteArray[5];
      value = value.toSigned(48);
    }
    return value;
  }

  static void showDialogWidget(BuildContext context){
    showDialog(
        context: context,
        builder: (ctx) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(color: ConstantColor.appColor),
              ),
            ),
          );
        }
    );
  }

  static Future<void> saveHistory(VideoModel video) async {
    DateTime now = DateTime.now();
    video.updatedAt = DateFormat("yyyy년 MM월 dd일(E)", "ko").format(now);
    List<VideoModel> models = await getVideoHistories();
    if(!await Utils.isExistVideo(video)){
      models.insert(0, video);
    }else{
      updateVideo(video);
      return;
    }
    saveHistories(models);
  }

  static Future<void> deleteVideo(VideoModel video) async {
    List<VideoModel> models = await getVideoHistories();
    for(int i=0;i<models.length;i++){
      if(isSameVideo(models[i], video)){
        models.removeAt(i);
        break;
      }
    }
    await saveHistories(models);
  }

  static Future<void> saveHistories(List<VideoModel> videos) async {
    final encode = jsonEncode(videos);
    await _storage.write(key: "videoModels_${Constants.user!.id}", value: encode);
    await Constants.fetchVideoHistoryModels();
  }


  static Future<bool> isExistVideo(VideoModel video) async {
    List<VideoModel> models = await getVideoHistories();
    for(int i=0;i<models.length;i++){
      if(isSameVideo(models[i], video)){
        return true;
      }
    }
    return false;
  }

  static bool isSameVideo(VideoModel model1, VideoModel model2) {
    if(model1.id == model2.id){
      return true;
    }
    return false;
  }

  static Future<List<VideoModel>> getVideoHistories() async {
    String result = await _storage.read(key: "videoModels_${Constants.user!.id}") ?? "[]";
    final decode = jsonDecode(result);
    List<VideoModel> models = [];
    if(decode is List<dynamic>) {
      for(final e in decode){
        models.add(VideoModel.fromJson(e));
      }
    }
    return models;
  }

  static Future<void> updateVideo(VideoModel video) async {
    List<VideoModel> models = await getVideoHistories();
    for(int i=0;i<models.length;i++){
      if(isSameVideo(models[i], video)){
        models.removeAt(i);
        break;
      }
    }
    models.insert(0, video);
    await saveHistories(models);
  }


  // 로딩 다이얼로그 위젯
  static void showLoadingDialogWidget(BuildContext context){
    showDialog(
        context: context,
        builder: (ctx) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: SizedBox(
                width: Get.width * 0.1,
                height: Get.width * 0.1,
                child: CircularProgressIndicator(color: ConstantColor.appColor),
              ),
            ),
          );
        }
    );
  }

  static Future<String> getAutoEmail() async {
    String? autoEmail = await _storage.read(key: "autoEmail");
    return autoEmail ?? "";
  }

  static Future<String> getAutoSNSType() async {
    String? autoSnsType = await _storage.read(key: "autoSnsType");
    return autoSnsType ?? "";
  }

  static Future<String> getAutoToken() async {
    String? autoProvider = await _storage.read(key: "autoToken");
    return autoProvider ?? "";
  }

  static Future<String> getAutoPassword() async {
    String? autoProvider = await _storage.read(key: "autoPassword");
    return autoProvider ?? "";
  }

  static Future<void> releaseAutoLogin() async {
    await _storage.write(key: "autoEmail", value: "");
    await _storage.write(key: "autoSnsType", value: "");
    await _storage.write(key: "autoToken", value: "");
    await _storage.write(key: "autoPassword", value: "");
    await _storage.write(key: "isAutoLogin", value: "false");
  }

  // 자동로그인 셋팅
  static Future<void> setAutoLogin(String email, String password, String token, String snsType) async {
    await _storage.write(key: "autoEmail", value: email);
    await _storage.write(key: "autoPassword", value: password);
    await _storage.write(key: "autoSnsType", value: snsType);
    await _storage.write(key: "autoToken", value: token);
    await _storage.write(key: "isAutoLogin", value: "true");
  }

  static void showToast(String text){
    Fluttertoast.showToast(msg: text,
        gravity: ToastGravity.BOTTOM,
        fontSize: 20,
        toastLength: Toast.LENGTH_SHORT
    );
  }

  static String getStringTime(String time){
    DateTime dateTime = DateTime.parse(time).toLocal();
    DateTime now = DateTime.now();

    Duration duration = now.difference(dateTime);
    if(duration.inSeconds > 60){
      if(duration.inMinutes > 60){
        if(duration.inHours > 24){
          if(duration.inDays > 30){
            int days = duration.inDays;
            if(days > 365){
              return "${(days/365).toInt()}년 전";
            }else{
              return "${(days/30).toInt()}달 전";
            }
          }else{
            return"${duration.inDays}일 전";
          }
        }else{
          return "${duration.inHours}시간 전";
        }
      }else{
        return "${duration.inMinutes}분 전";
      }
    }else{
      return "${duration.inSeconds}초 전";
    }
  }

  static Future<void> urlLaunch(String url) async {
    Uri _uri = Uri.parse(url);
    if (!await launchUrl(_uri)) {
      throw Exception('Could not launch $_uri');
    }
  }


  static String getDateTimeToString(DateTime day){
    String result = DateFormat("yyyy-MM-dd").format(day);
    return result;
  }

  static String getDateString(String time) {
    DateTime dateTime = DateTime.parse(time).toLocal();
    DateFormat formatter = DateFormat('yyyy.MM.dd');
    String strToday = formatter.format(dateTime);
    return strToday;
  }

  static String getToday(){
    DateTime now = DateTime.now();
    DateFormat formatter = DateFormat('yyyy.MM.dd');
    String strToday = formatter.format(now);
    return strToday;
  }

  static String getBeforeday(int before){
    DateTime today = DateTime.now();
    DateFormat formatter = DateFormat('MM.dd');
    String strBefore = formatter.format(today.subtract(Duration(days: before)));
    return strBefore;
  }

  static String getMinSecString(int duration){
    int min = (duration/60).toInt();
    int sec = duration%60;

    if(min >= 60){
      int hour = (min/60).toInt();
      min = min%60;
      return "${hour.toString().padLeft(2, "0")}}:${min.toString().padLeft(2, "0")}:${sec.toString().padLeft(2,"0")}";
    }

    return "${min.toString().padLeft(2, "0")}:${sec.toString().padLeft(2,"0")}";
  }

  static String getMinSecStringEng(int duration){
    int min = (duration/60).toInt();

    if(min >= 60){
      int hour = (min/60).toInt();
      min = min%60;
      return "${hour.toString()}H ${min.toString()}M";
    }

    return "${min.toString()}M";
  }


  static String toPrice(int price) {
    final formatCurrency = NumberFormat.simpleCurrency(
        locale: "ko_KR", name: "", decimalDigits: 0);

    return formatCurrency.format(price);
  }

  static String parseVersionFromYaml(String yamlVersion) {
    return yamlVersion.split('+')[0];
  }

}

///
///
/// shared_preferences helpers
Future<T?> getData<T>({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final value = prefs.get(key);

  return (value is T) ? value : null;
}

Future<bool> saveData({
  required String key,
  required Object value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  if (value is int) {
    return prefs.setInt(key, value);
  } else if (value is double) {
    return prefs.setDouble(key, value);
  } else if (value is String) {
    return prefs.setString(key, value);
  } else if (value is bool) {
    return prefs.setBool(key, value);
  } else {
    return false;
  }
}

/// Remove data with [key].
Future<bool> removeData({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  return prefs.remove(key);
}
