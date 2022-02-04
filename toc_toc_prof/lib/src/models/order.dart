import 'package:toc_toc_prof/src/models/history/gift.dart';
import 'package:toc_toc_prof/src/models/order/client.dart';
import 'package:toc_toc_prof/src/models/order/image_order.dart';
import 'package:toc_toc_prof/src/models/order/status_tracking.dart';
import 'package:toc_toc_prof/src/models/professional.dart';
import 'package:toc_toc_prof/src/models/order/suborder.dart';

import 'address.dart';

class Order {
  Order({
    this.id,
    this.comments,
    this.tip,
    this.total,
    this.discount,
    this.couponValue,
    this.meters,
    this.paymentStatus,
    this.type,
    this.suborders,
    this.address,
    this.orderStatus,
    this.professional,
    this.gifts,
    this.client,
    this.createdAt,
    this.imageOrder
  });

  int? id;
  String? comments;
  String? tip;
  String? total;
  String? discount;
  String? couponValue;
  String? meters;
  String? paymentStatus;
  String? type;
  List<Suborder>? suborders;
  Address? address;
  StatusTracking? orderStatus;
  Professional? professional;
  List<Gifts>? gifts;
  Client? client;
  DateTime? createdAt;
  List<ImageOrder>? imageOrder;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json["id"],
    comments: json["comments"],
    tip: json["tip"].toString(),
    total: json["total"].toString(),
    discount: json["discount"].toString(),
    couponValue: json["couponValue"].toString(),
    meters: json["meters"].toString(),
    paymentStatus: json["paymentStatus"],
    type: json["type"],
    suborders: List<Suborder>.from(json["suborders"].map((x) => Suborder.fromJson(x))),
    address: Address.fromJson(json["address"]),
    orderStatus: json["orderStatus"]==null?null:StatusTracking.fromJson(json["orderStatus"]),
    professional: Professional.fromJson(json["professional"]),
    gifts: List<Gifts>.from(json["gifts"].map((x) => Gifts.fromJson(x))),
    client: Client.fromJson(json["user"]),
    imageOrder: List<ImageOrder>.from(json["images"].map((x) => ImageOrder.fromJson(x))),
    createdAt: DateTime.parse(json["createdAt"]),
  );


}