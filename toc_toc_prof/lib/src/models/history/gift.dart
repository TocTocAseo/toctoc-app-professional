class Gifts {
  Gifts({
    int? id,
    Gift? gift,}){
    _id = id;
    _gift = gift;
  }

  Gifts.fromJson(dynamic json) {
    _id = json['id'];
    _gift = json['gift'] != null ? Gift.fromJson(json['gift']) : null;
  }
  int? _id;
  Gift? _gift;

  int? get id => _id;
  Gift? get gift => _gift;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    if (_gift != null) {
      map['gift'] = _gift?.toJson();
    }
    return map;
  }

}

class Gift {
  Gift({
    int? id,
    GiftProperties? giftProperties,}){
    _id = id;
    _giftProperties = giftProperties;
  }

  Gift.fromJson(dynamic json) {
    _id = json['id'];
    _giftProperties = json['giftProperties'] != null ? GiftProperties.fromJson(json['giftProperties']) : null;
  }
  int? _id;
  GiftProperties? _giftProperties;

  int? get id => _id;
  GiftProperties? get giftProperties => _giftProperties;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    if (_giftProperties != null) {
      map['giftProperties'] = _giftProperties?.toJson();
    }
    return map;
  }

}

class GiftProperties {
  GiftProperties({
    int? id,
    int? discountPercent,
    String? name,
    int? hours,
    dynamic machine,}){
    _id = id;
    _discountPercent = discountPercent;
    _name = name;
    _hours = hours;
    _machine = machine;
  }

  GiftProperties.fromJson(dynamic json) {
    _id = json['id'];
    _discountPercent = json['discountPercent'];
    _name = json['name'];
    _hours = json['hours'];
    _machine = json['machine'];
  }
  int? _id;
  int? _discountPercent;
  String? _name;
  int? _hours;
  dynamic _machine;

  int? get id => _id;
  int? get discountPercent => _discountPercent;
  String? get name => _name;
  int? get hours => _hours;
  dynamic get machine => _machine;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['discountPercent'] = _discountPercent;
    map['name'] = _name;
    map['hours'] = _hours;
    map['machine'] = _machine;
    return map;
  }

}