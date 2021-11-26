class Professional {
  Professional({
    this.id,
    this.fullName,
    this.photoUrl,
    this.skill,
  });

  String? id;
  String? fullName;
  String? photoUrl;
  String? skill;

  factory Professional.fromJson(Map<String, dynamic> json) => Professional(
    id: json["id"],
    fullName: json["fullname"],
    photoUrl: json["photoUrl"],
    skill: json["skill"],
  );


}