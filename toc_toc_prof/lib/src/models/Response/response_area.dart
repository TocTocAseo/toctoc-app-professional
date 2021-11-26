import '../order/area.dart';

class ResponseArea {
  ResponseArea({
    this.id,
    this.area,
  });

  int? id;
  Area? area;

  factory ResponseArea.fromJson(Map<String, dynamic> json) => ResponseArea(
    id: json["id"],
    area: Area.fromJson(json["area"]),
  );


}