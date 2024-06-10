
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

import '../constants/constants.dart';
import '../constants/utils.dart';

class DioClient {
  static final String baseUrl = "http://211.253.28.27:3000";

  static Dio getInstance(String baseUrl) {
    Dio dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: Duration(seconds: 45),
          receiveTimeout: Duration(seconds: 30),
          validateStatus: (status) {
            return status! <= 500;
          },
        )
    );
    dio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) async {
          if((Constants.accessToken ?? "").isNotEmpty) {
            String token = "Bearer ${Constants.accessToken}";
            options.headers["Authorization"] = "${token}";
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (response.statusCode == 400) {
            Utils.showToast(response.data["message"]);
            return handler.reject(
                DioException(requestOptions: response.requestOptions));
          } else {
            return handler.next(response);
          }
        },
        onError: (DioError e, handler) async {
          print("::: Api error : $e");

          if (e.response == null) {
            Utils.showToast("네트워크가 불안정합니다.");
          } else {
            try {
              print(e.response?.requestOptions.path);
            } catch (error) {

            }
            try {
              // String errorMsg = e.response?.data["message"];
              // Utils.showToast(errorMsg);
              return;
            } catch (errMsg) {
              print(errMsg);
            }
          }
          return handler.next(e);
        }));
    return dio;
  }

  static Future<Response> login(String phone, String password) {
    Dio loginDio = getInstance(baseUrl);
    String encode = "Basic ${base64.encode(utf8.encode("${phone}:${password}"))}";
    loginDio.options.headers["authorization"] = encode;
    return loginDio.post("/api/v1/auth/user/login");
  }

  static Future<Response> signup(String name, String schoolName, String academyName, String campusName, String phoneNumber, String parentPhoneNumber, String password, String email) {
    final data = jsonEncode({
      "name": name,
      "schoolName": schoolName,
      "academyName": academyName,
      "campusName": campusName,
      "phoneNumber": phoneNumber,
      "parentPhoneNumber": parentPhoneNumber,
      "password": password,
      "email": email,
    });
    return getInstance(baseUrl).post("/api/v1/auth/user/register", data: data);
  }

  static Future<Response> getUserInfo() {

    return getInstance(baseUrl).get("/api/v1/users/me");
  }

  static Future<Response> getTodayVideos() {

    return getInstance(baseUrl).get("/api/v1/videos/me");
  }

  static Future<Response> patchVideoViewCounts(int videoId) {

    return getInstance(baseUrl).patch("/api/v1/videos/${videoId}/views");
  }
}