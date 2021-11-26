class Area {
  Area({
    this.id,
    this.name,
    this.description,
    this.additionalText,
    this.photoUrl,
    this.icon,
    this.value,
    this.hours,
  });

  dynamic id;
  String? name;
  String? description;
  String? additionalText;
  String? photoUrl;
  String? icon;
  String? value;
  String? hours;

  factory Area.fromJson(Map<String, dynamic> json) =>
      Area(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        additionalText: json["aditionalText"],
        photoUrl: json["photoUrl"],
        icon: json["icon"],
        value: json["value"].toString(),
        hours: json["hours"].toString(),
      );

}