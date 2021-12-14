import 'package:toc_toc_prof/src/models/order/status_tracking.dart';

class Address {
  Address({
    this.typeStreet,
    this.neighborhood,
    this.typeHouse,
    this.street,
    this.streetNumber,
    this.interior,
    this.numberInterior,
    this.indication,
    this.latitude,
    this.longitude,
    this.city,
  });

  String? typeStreet;
  String? neighborhood;
  String? typeHouse;
  String? street;
  String? streetNumber;
  String? interior;
  String? numberInterior;
  String? indication;
  String? latitude;
  String? longitude;
  StatusTracking? city;

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    typeStreet: json["typeStreet"],
    neighborhood: json["neighborhood"],
    typeHouse: json["typeHouse"],
    street: json["street"],
    streetNumber: json["streetNumber"],
    interior: json["interior"],
    numberInterior: json["numberInterior"],
    indication: json["Indication"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    city: StatusTracking.fromJson(json["city"]),
  );

}