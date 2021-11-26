
import '../User.dart';

class ResponseUser {
  ResponseUser({
    this.user,
    this.authToken,
  });

  User? user;
  String? authToken;

  factory ResponseUser.fromJson(Map<String, dynamic> json) => ResponseUser(
    user: User.fromJson(json["user"]),
    authToken: json["authToken"],
  );

}

