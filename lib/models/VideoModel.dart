

import 'package:intl/intl.dart';

class VideoModel {
  late int id;
  late String lectureCode;
  late String subjectName;
  late String lectureName;
  late String title;
  late String url;
  late int views ;
  late String createdAt;
  late String thumbnail;
  late String updatedAt;

  VideoModel.fromJson(Map<String, dynamic> json) {
    id = json["id"] ?? 0;
    views = json["views"] ?? 0;
    lectureCode = json["lectureCode"] ?? "";
    subjectName = json["subjectName"] ?? "";
    lectureName = json["lectureName"] ?? "";
    title = json["title"] ?? "";
    createdAt = json["createdAt"] ?? "";
    url = json["url"] ?? "";
    if(url.contains("&list=")){
      url = url.split("&list=")[0];
    }
    String youtubeId = url.substring(url.length -11);
    thumbnail = "https://img.youtube.com/vi/${youtubeId}/0.jpg";
    DateTime now = DateTime.now();
    updatedAt = DateFormat("yyyy년 MM월 dd일(E)", "ko").format(now);
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = id;
    json['views'] = views;
    json['lectureCode'] = lectureCode;
    json['subjectName'] = subjectName;
    json['lectureName'] = lectureName;
    json['title'] = title;
    json['url'] = url;
    json['createdAt'] = createdAt;
    json['thumbnail'] = thumbnail;

    return json;
  }
}