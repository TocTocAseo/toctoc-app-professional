class ImageOrder {
  ImageOrder({
    this.id,
    this.image,
  });

  int? id;
  String? image;

  factory ImageOrder.fromJson(Map<String, dynamic> json) => ImageOrder(
    id: json["id"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
  };
}