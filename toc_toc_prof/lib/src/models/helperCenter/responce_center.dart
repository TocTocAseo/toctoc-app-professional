import 'data_helper.dart';

class HelperCenter {
  HelperCenter({
    this.code,
    this.message,
    this.status,
    this.data,});

  HelperCenter.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataHelper.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataHelper? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}