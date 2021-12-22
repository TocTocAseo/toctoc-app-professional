class User {
  User({
    this.id,
    this.fullName,
    this.occupation,
    this.email,
    this.recoveryCode,
    this.photoUrl,
    this.skill,
    this.phoneNumber,
    this.verifyAccount,
    this.pdfProsecutor,
    this.pdfCv,
    this.type,
    this.rate,
  });

  String? id;
  String? fullName;
  String? occupation;
  String? email;
  String? recoveryCode;
  String? photoUrl;
  String? skill;
  String? phoneNumber;
  bool? verifyAccount;
  String? pdfProsecutor;
  String? pdfCv;
  String? type;
  String? rate;

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    fullName: json["fullname"],
    occupation: json["ocupation"],
    email: json["email"],
    recoveryCode: json["recoveryCode"],
    photoUrl: json["photoUrl"],
    skill: json["skill"],
    phoneNumber: json["phoneNumber"],
    verifyAccount: json["verifyAccount"],
    pdfProsecutor: json["pdfProsecutor"],
    pdfCv: json["pdfCV"],
    type: json["type"],
    rate: json["rate"].toString(),
  );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullname'] = this.fullName;
    data['ocupation'] = this.occupation;
    data['email'] = this.email;
    data['recoveryCode'] = this.recoveryCode;
    data['photoUrl'] = this.photoUrl;
    data['skill'] = this.skill;
    data['phoneNumber'] = this.phoneNumber;
    data['verifyAccount'] = this.verifyAccount;
    data['pdfProsecutor'] = this.pdfProsecutor;
    data['pdfCV'] = this.pdfCv;
    data['type'] = this.type;
    data['rate'] = this.rate;
    return data;
  }
}
