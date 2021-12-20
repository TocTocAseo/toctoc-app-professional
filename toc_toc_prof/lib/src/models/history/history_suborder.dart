import 'package:toc_toc_prof/src/models/history/history_area.dart';
import 'package:toc_toc_prof/src/models/order/activity.dart';

class Suborders {
  Suborders({
    int? id,
    int? startHour,
    int? endHour,
    String? date,
    int? totalperday,
    int? rateService,
    int? rateProfessional,
    String? statusRateService,
    String? statusRateProfessional,
    dynamic professionalComment,
    List<Activity>? activities,
    List<Areas>? areas,
    SuborderStatus? suborderStatus,}){
    _id = id;
    _startHour = startHour;
    _endHour = endHour;
    _date = date;
    _totalperday = totalperday;
    _rateService = rateService;
    _rateProfessional = rateProfessional;
    _statusRateService = statusRateService;
    _statusRateProfessional = statusRateProfessional;
    _professionalComment = professionalComment;
    _activities = activities;
    _areas = areas;
    _suborderStatus = suborderStatus;
  }

  Suborders.fromJson(dynamic json) {
    _id = json['id'];
    _startHour = json['startHour'];
    _endHour = json['endHour'];
    _date = json['date'];
    _totalperday = json['totalperday'];
    _rateService = json['rateService'];
    _rateProfessional = json['rateProfessional'];
    _statusRateService = json['statusRateService'];
    _statusRateProfessional = json['statusRateProfessional'];
    _professionalComment = json['professionalComment'];
    if (json['activities'] != null) {
      _activities = [];
      json['activities'].forEach((v) {
        _activities?.add(Activity.fromJson(v));
      });
    }
    if (json['areas'] != null) {
      _areas = [];
      json['areas'].forEach((v) {
        _areas?.add(Areas.fromJson(v));
      });
    }
    _suborderStatus = json['suborderStatus'] != null ? SuborderStatus.fromJson(json['suborderStatus']) : null;
  }
  int? _id;
  int? _startHour;
  int? _endHour;
  String? _date;
  int? _totalperday;
  int? _rateService;
  int? _rateProfessional;
  String? _statusRateService;
  String? _statusRateProfessional;
  dynamic _professionalComment;
  List<Activity>? _activities;
  List<Areas>? _areas;
  SuborderStatus? _suborderStatus;

  int? get id => _id;
  int? get startHour => _startHour;
  int? get endHour => _endHour;
  String? get date => _date;
  int? get totalperday => _totalperday;
  int? get rateService => _rateService;
  int? get rateProfessional => _rateProfessional;
  String? get statusRateService => _statusRateService;
  String? get statusRateProfessional => _statusRateProfessional;
  dynamic get professionalComment => _professionalComment;
  List<Activity>? get activities => _activities;
  List<Areas>? get areas => _areas;
  SuborderStatus? get suborderStatus => _suborderStatus;

}
class SuborderStatus {
  SuborderStatus({
    int? id,
    String? name,}){
    _id = id;
    _name = name;
  }

  SuborderStatus.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  int? _id;
  String? _name;

  int? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}