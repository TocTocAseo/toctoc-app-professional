import 'package:toc_toc_prof/src/models/helperCenter/number.dart';

class DataHelper {
  DataHelper({
    this.totalItems,
    this.items,
  });

  DataHelper.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(Numbers.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<Numbers>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
