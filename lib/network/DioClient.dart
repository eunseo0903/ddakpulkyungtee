import 'dart:convert';
import 'package:dio/dio.dart';
import '../constants/constants.dart';
import '../constants/utils.dart';

class DioClient {
  static const String baseUrl = "http://211.253.28.27:3000";

  static Dio getInstance(String baseUrl) {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 45),
        receiveTimeout: const Duration(seconds: 30),
        responseType: ResponseType.json, // JSON으로 응답 파싱
        validateStatus: (status) => status! <= 500,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // 회원가입, 로그인 API에는 토큰 추가하지 않음
          if (!(options.path.contains("/register") || options.path.contains("/login"))) {
            if ((Constants.accessToken ?? "").isNotEmpty) {
              String token = "Bearer ${Constants.accessToken}";
              options.headers["Authorization"] = token;
            }
          }
          // Content-Type 명시
          options.headers["Content-Type"] = "application/json";
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (response.statusCode != null && response.statusCode! >= 400) {
            String message = "알 수 없는 오류";

            try {
              if (response.data is Map<String, dynamic>) {
                final msg = response.data["message"];
                if (msg is String) {
                  message = msg;
                } else if (msg is List && msg.isNotEmpty) {
                  message = msg[0].toString(); // 리스트일 경우 첫 번째 메시지 사용
                }
              }
            } catch (_) {}

            Utils.showToast(message);
            return handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
              ),
            );
          } else {
            return handler.next(response);
          }
        },
        onError: (DioException e, handler) async {
          // 오류 발생 시 서버 응답 내용 출력
          print("::: Error response: ${e.response?.data}");
          print("::: Api error : $e");

          if (e.type == DioExceptionType.connectionTimeout ||
              e.type == DioExceptionType.receiveTimeout ||
              e.type == DioExceptionType.sendTimeout ||
              e.response == null) {
            Utils.showToast("서버 연결이 지연되고 있습니다. 잠시 후 다시 시도해주세요.");
          } else if (e.response != null) {
            String message = "알 수 없는 오류";

            try {
              if (e.response!.data is Map<String, dynamic>) {
                message = e.response!.data["message"] ?? message;
              } else if (e.response!.data is String) {
                final Map<String, dynamic> data = jsonDecode(e.response!.data);
                message = data["message"] ?? message;
              }
            } catch (_) {}

            Utils.showToast(message);
          }

          return handler.next(e);


        },
      ),
    );

    return dio;
  }

  static Future<Response> login(String phone, String password) {
    Dio loginDio = getInstance(baseUrl);
    String encode = "Basic ${base64.encode(utf8.encode("$phone:$password"))}";
    loginDio.options.headers["Authorization"] = encode; // 대문자 Authorization
    return loginDio.post("/api/v1/auth/user/login");
  }

  static Future<Response> signup(String name, String schoolName, String academyName,
      String campusName, String phoneNumber, String parentPhoneNumber, String password, String email) {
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

    return getInstance(baseUrl).post(
      "/api/v1/auth/user/register",
      data: data,
      options: Options(headers: {"Content-Type": "application/json"}),
    );
  }

  static Future<Response> getUserInfo() {
    return getInstance(baseUrl).get("/api/v1/users/me");
  }

  static Future<Response> getTodayVideos() {
    return getInstance(baseUrl).get("/api/v1/videos/me");
  }

  static Future<Response> patchVideoViewCounts(int videoId) {
    return getInstance(baseUrl).patch("/api/v1/videos/$videoId/views");
  }
}
