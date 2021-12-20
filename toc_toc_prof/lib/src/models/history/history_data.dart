import 'package:toc_toc_prof/src/models/history/history_item.dart';

class HistoryData {
  HistoryData({
    int? totalItems,
    List<HistoryItems>? items,}){
    _totalItems = totalItems;
    _items = items;
  }

  HistoryData.fromJson(dynamic json) {
    _totalItems = json['totalItems'];
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(HistoryItems.fromJson(v));
      });
    }
  }
  int? _totalItems;
  List<HistoryItems>? _items;

  int? get totalItems => _totalItems;
  List<HistoryItems>? get items => _items;

}