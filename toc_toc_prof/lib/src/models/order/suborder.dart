import 'package:toc_toc_prof/src/models/Response/response_area.dart';
import 'package:toc_toc_prof/src/models/order/activity.dart';
import 'package:toc_toc_prof/src/models/order/status_tracking.dart';

class Suborder {
  Suborder({
    this.id,
    this.startHour,
    this.endHour,
    this.dateOrder,
    this.totalperday,
    this.rateService,
    this.rateProfessional,
    this.statusRateService,
    this.statusRateProfessional,
    this.activities,
    this.areas,
    this.suborderStatus
  });

  int? id;
  String? startHour;
  String? endHour;
  String? dateOrder;
  String? totalperday;
  String? rateService;
  String? rateProfessional;
  String? statusRateService;
  String? statusRateProfessional;
  List<Activity>? activities;
  List<ResponseArea>? areas;
  StatusTracking? suborderStatus;

  factory Suborder.fromJson(Map<String, dynamic> json) => Suborder(
    id: json["id"],
    startHour: json["startHour"].toString(),
    endHour: json["endHour"].toString(),
    dateOrder: json["date"].toString(),
    totalperday: json["totalperday"].toString(),
    rateService: json["rateService"].toString(),
    rateProfessional: json["rateProfessional"].toString(),
    statusRateService: json["statusRateService"],
    statusRateProfessional: json["statusRateProfessional"],
    activities:json["activities"]==[]?null: List<Activity>.from(json["areas"].map((x) => Activity.fromJson(x))),
    areas:json["areas"]==[]?null: List<ResponseArea>.from(json["areas"].map((x) => ResponseArea.fromJson(x))),
    suborderStatus:json["suborderStatus"]==null?null:StatusTracking.fromJson(json["suborderStatus"]),
  );

}