class OrderStatus {
  OrderStatus({
    this.name,
  });

  String? name;

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
  };
}