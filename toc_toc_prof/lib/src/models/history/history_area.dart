import 'package:toc_toc_prof/src/models/order/area.dart';

class Areas {
  Areas({
    int? id,
    Area? area,}){
    _id = id;
    _area = area;
  }

  Areas.fromJson(dynamic json) {
    _id = json['id'];
    _area = json['area'] != null ? Area.fromJson(json['area']) : null;
  }
  int? _id;
  Area? _area;

  int? get id => _id;
  Area? get area => _area;

}
