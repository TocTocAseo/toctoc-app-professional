
import 'package:toc_toc_prof/src/models/history/history_data.dart';

class History {
  History({
      int? code,
      String? message,
      bool? status,
    HistoryData? data,}){
    _code = code;
    _message = message;
    _status = status;
    _data = data;
}

  History.fromJson(dynamic json) {
    _code = json['code'];
    _message = json['message'];
    _status = json['status'];
    _data = json['data'] != null ? HistoryData.fromJson(json['data']) : null;
  }
  int? _code;
  String? _message;
  bool? _status;
  HistoryData? _data;

  int? get code => _code;
  String? get message => _message;
  bool? get status => _status;
  HistoryData? get data => _data;

}