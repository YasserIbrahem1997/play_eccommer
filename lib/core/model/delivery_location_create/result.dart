import 'package:e_commerce_with_odoo/core/model/delivery_location/delivery_location.dart';
import 'package:e_commerce_with_odoo/core/model/model.dart';

class Result with Model {
  int? _status;
  DeliveryLocation? _response;
  String? _message;

  Result({
    int? status,
    DeliveryLocation? response,
    String? message,
  }) {
    _status = status;
    _response = response;
    _message = message;
  }

  int? get status => _status;

  DeliveryLocation? get response => _response;

  String? get message => _message;

  Result.fromJson(dynamic json) {
    _status = json['status'];
    _response = json['response'] != null
        ? DeliveryLocation.fromJson(json['response'])
        : null;
    _message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    return map;
  }
}
