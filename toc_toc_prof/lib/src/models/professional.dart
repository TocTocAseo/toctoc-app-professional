import 'package:toc_toc_prof/src/utils/strings.dart';

class Professional {
  Professional(
      {this.id,
      this.fullName,
      this.photoUrl,
      this.skill,
      this.ocupation,
      this.rate,
      this.email,
      this.phoneNumber});

  String? id;
  String? fullName;
  String? photoUrl;
  String? skill;
  String? ocupation;
  int? rate;
  String? email;
  String? phoneNumber;

  factory Professional.fromJson(Map<String, dynamic> json) => Professional(
      id: json["id"],
      fullName: json["fullname"],
      photoUrl: json["photoUrl"],
      skill: json["skill"],
      ocupation: json["ocupation"],
      rate: json["rate"],
      email: json["email"],
      phoneNumber: json["phoneNumber"]);

}
