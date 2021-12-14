class StatusTracking {
  StatusTracking({
    this.id,
    this.name,
  });

  int? id;
  String? name;
  bool isActive = false;

  StatusTracking.status(
      this.id,
      this.name,
      );

  factory StatusTracking.fromJson(Map<String, dynamic> json) => StatusTracking(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}