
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


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user'] = this.user;
    data['authToken'] = this.authToken;
    return data;
  }
}

