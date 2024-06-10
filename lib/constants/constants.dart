
// BLE에 사용되는 상수값
import 'package:ddakpulkyungtee/constants/utils.dart';
import 'package:ddakpulkyungtee/models/UserModel.dart';
import 'package:ddakpulkyungtee/models/VideoModel.dart';
import 'package:intl/intl.dart';

// 모티 데이터 싱글톤
class Constants {
  static String? accessToken;
  static UserModel? user = null;
  static List<VideoModel> todayVideos = [];
  static List<VideoModel> videoHistories = [];

  static Future<void> fetchVideoHistoryModels() async {
    videoHistories = await Utils.getVideoHistories();
  }
}