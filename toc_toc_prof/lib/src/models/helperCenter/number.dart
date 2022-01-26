class Numbers {
  Numbers({
    this.id,
    this.resource,
    this.type,});

  Numbers.fromJson(dynamic json) {
    id = json['id'];
    resource = json['resource'];
    type = json['type'];
  }
  int? id;
  String? resource;
  String? type;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['resource'] = resource;
    map['type'] = type;
    return map;
  }

}