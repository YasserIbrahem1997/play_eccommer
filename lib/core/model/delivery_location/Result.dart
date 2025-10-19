import 'package:e_commerce_with_odoo/core/model/delivery_location/delivery_location.dart';

class Result {
  List<DeliveryLocation>? _deliveryLocation;

  Result({
    List<DeliveryLocation>? deliveryLocation,
  }) {
    _deliveryLocation = deliveryLocation;
  }

  List<DeliveryLocation>? get deliveryLocation => _deliveryLocation;

  Result.fromJson(dynamic json) {
    if (json['delivery_location'] != null) {
      _deliveryLocation = [];
      json['delivery_location'].forEach((v) {
        _deliveryLocation?.add(DeliveryLocation.fromJson(v));
      });
    }
  }
}
