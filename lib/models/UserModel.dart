

class UserModel {
  late int id;
  late String name;
  late String email;
  late String academyName;
  late String campusName;
  late String schoolName;
  late String phoneNumber;
  late String parentPhoneNumber;
  late String password;
  late String createdAt;

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json["id"] ?? 0;
    name = json["name"] ?? "";
    email = json["email"] ?? "";
    academyName = json["academyName"] ?? "";
    campusName = json["campusName"] ?? "";
    schoolName = json["schoolName"] ?? "";
    phoneNumber = json["phoneNumber"] ?? "";
    parentPhoneNumber = json["parentPhoneNumber"] ?? "";
    password = json["password"] ?? "";
    createdAt = json["createdAt"] ?? "";
  }
}