class Client {
  Client({
    this.id,
    this.fullName,
    this.photoUrl,

  });

  String? id;
  String? fullName;
  String? photoUrl;


  factory Client.fromJson(Map<String, dynamic> json) => Client(
    id: json["id"],
    fullName: json["fullname"],
    photoUrl: json["photoUrl"]
  );


}