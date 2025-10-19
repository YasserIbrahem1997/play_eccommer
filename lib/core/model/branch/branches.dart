import 'package:e_commerce_with_odoo/core/model/model.dart';

class Branches with Model {
  int? _branchId;
  String? _branchName;
  String? _city;
  double? _latitude;
  double? _longitude;
  double? _distanceKm;

  Branches({
    int? branchId,
    String? branchName,
    String? city,
    double? latitude,
    double? longitude,
    double? distanceKm,
    double? amountDistance,
  })  : _branchId = branchId,
        _branchName = branchName,
        _city = city,
        _latitude = latitude,
        _longitude = longitude,
        _distanceKm = distanceKm;

  int get branchId => _branchId ?? 0;

  String get branchName => _branchName ?? '';

  String get city => _city ?? '';

  double get latitude => _latitude ?? 0.0;

  double get longitude => _longitude ?? 0.0;

  double get distanceKm => _distanceKm ?? 0.0;

  set setDistanceKm(double? distanceKm) => _distanceKm = distanceKm;

  Branches.fromJson(dynamic json) {
    _branchId = intFromJson(json, 'branch_id');
    _branchName = stringFromJson(json, 'branch_name');
    _city = stringFromJson(json, 'city');
    _latitude = doubleFromJson(json, 'latitude', decimal: 10);
    _longitude = doubleFromJson(json, 'longitude', decimal: 10);
    _distanceKm = doubleFromJson(json, 'distance_km');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['branch_id'] = _branchId;
    map['branch_name'] = _branchName;
    map['city'] = _city;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['distance_km'] = _distanceKm;
    return map;
  }

  @override
  String toString() {
    return 'Branches{_branchId: $_branchId,_city: $_city , _branchName: $_branchName, _latitude: $_latitude, _longitude: $_longitude, _distanceKm: $_distanceKm}';
  }
}
