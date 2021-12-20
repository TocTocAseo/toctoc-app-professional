import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/history/gift.dart';
import 'package:toc_toc_prof/src/models/history/history_suborder.dart';
import 'package:toc_toc_prof/src/models/history/order_status.dart';
import 'package:toc_toc_prof/src/models/professional.dart';
import 'package:toc_toc_prof/src/models/user.dart';

class HistoryItems {
  HistoryItems({
    int? id,
    String? comments,
    int? tip,
    int? total,
    int? discount,
    int? couponValue,
    int? meters,
    String? paymentStatus,
    String? type,
    String? createdAt,
    List<Suborders>? suborders,
    Address? address,
    OrderStatus? orderStatus,
    Professional? professional,
    List<Gifts>? gifts,
    List<String>? images,
    User? user,}){
    _id = id;
    _comments = comments;
    _tip = tip;
    _total = total;
    _discount = discount;
    _couponValue = couponValue;
    _meters = meters;
    _paymentStatus = paymentStatus;
    _type = type;
    _createdAt = createdAt;
    _suborders = suborders;
    _address = address;
    _orderStatus = orderStatus;
    _professional = professional;
    _gifts = gifts;
    _user = user;
  }

  HistoryItems.fromJson(dynamic json) {
    _id = json['id'];
    _comments = json['comments'];
    _tip = json['tip'];
    _total = json['total'];
    _discount = json['discount'];
    _couponValue = json['couponValue'];
    _meters = json['meters'];
    _paymentStatus = json['paymentStatus'];
    _type = json['type'];
    _createdAt = json['createdAt'];
    if (json['suborders'] != null) {
      _suborders = [];
      json['suborders'].forEach((v) {
        _suborders?.add(Suborders.fromJson(v));
      });
    }
    _address = json['address'] != null ? Address.fromJson(json['address']) : null;
    _orderStatus = json['orderStatus'] != null ? OrderStatus.fromJson(json['orderStatus']) : null;
    _professional = json['professional'] != null ? Professional.fromJson(json['professional']) : null;
    if (json['gifts'] != null) {
      _gifts = [];
      json['gifts'].forEach((v) {
        _gifts?.add(Gifts.fromJson(v));
      });
    }
    _user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
  int? _id;
  String? _comments;
  int? _tip;
  int? _total;
  int? _discount;
  int? _couponValue;
  int? _meters;
  String? _paymentStatus;
  String? _type;
  String? _createdAt;
  List<Suborders>? _suborders;
  Address? _address;
  OrderStatus? _orderStatus;
  Professional? _professional;
  List<Gifts>? _gifts;
  User? _user;

  int? get id => _id;
  String? get comments => _comments;
  int? get tip => _tip;
  int? get total => _total;
  int? get discount => _discount;
  int? get couponValue => _couponValue;
  int? get meters => _meters;
  String? get paymentStatus => _paymentStatus;
  String? get type => _type;
  String? get createdAt => _createdAt;
  List<Suborders>? get suborders => _suborders;
  Address? get address => _address;
  OrderStatus? get orderStatus => _orderStatus;
  Professional? get professional => _professional;
  List<Gifts>? get gifts => _gifts;
  User? get user => _user;


}