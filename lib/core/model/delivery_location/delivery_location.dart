import 'package:e_commerce_with_odoo/core/model/model.dart';

class DeliveryLocation with Model {
  int? _id;
  String? _name;
  String? _companyName;
  String? _completeName;
  bool? _parentName;
  String? _phone;
  bool? _mobile;
  String? _email;
  String? _street;
  String? _street2;
  String? _tz;
  String? _city;
  String? _government;
  String? _countryName;
  double? _latitude;
  double? _longitude;

  DeliveryLocation({
    int? id,
    String? name,
    String? companyName,
    String? completeName,
    bool? parentName,
    String? phone,
    bool? mobile,
    String? email,
    String? street,
    String? street2,
    String? tz,
    String? city,
    String? government,
    String? countryName,
    double? latitude,
    double? longitude,
  }) {
    _id = id;
    _name = name;
    _companyName = companyName;
    _completeName = completeName;
    _parentName = parentName;
    _phone = phone;
    _mobile = mobile;
    _email = email;
    _street = street;
    _street2 = street2;
    _tz = tz;
    _city = city;
    _government = government;
    _countryName = countryName;
    _latitude = latitude;
    _longitude = longitude;
  }

  int? get id => _id;

  String? get name => _name;

  String? get companyName => _companyName;

  String? get completeName => _completeName;

  bool? get parentName => _parentName;

  String? get phone => _phone;

  bool? get mobile => _mobile;

  String? get email => _email;

  String? get street => _street;

  String? get street2 => _street2;

  String? get tz => _tz;

  String? get city => _city;

  String? get government => _government;

  String? get countryName => _countryName;

  double? get latitude => _latitude;

  double? get longitude => _longitude;

  DeliveryLocation.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _name = stringFromJson(json, 'name');
    _companyName = stringFromJson(json, 'company_name');
    _completeName = stringFromJson(json, 'complete_name');
    _parentName = boolFromJson(json, 'parent_name');
    _phone = stringFromJson(json, 'phone');
    _mobile = boolFromJson(json, 'mobile');
    _email = stringFromJson(json, 'email');
    _street = stringFromJson(json, 'street');
    _street2 = stringFromJson(json, 'street2');
    _tz = stringFromJson(json, 'tz');
    _city = stringFromJson(json, 'city');
    _government = stringFromJson(json, 'government');
    _countryName = stringFromJson(json, 'country_name');
    _latitude = doubleFromJson(json, 'latitude');
    _longitude = doubleFromJson(json, 'longitude');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['company_name'] = _companyName;
    map['complete_name'] = _completeName;
    map['parent_name'] = _parentName;
    map['phone'] = _phone;
    map['mobile'] = _mobile;
    map['email'] = _email;
    map['street'] = _street;
    map['street2'] = _street2;
    map['tz'] = _tz;
    map['city'] = _city;
    map['government'] = _government;
    map['country_name'] = _countryName;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

  Map<String, dynamic> toJsonCreate() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['street'] = _street;
    map['street2'] = _street2;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

  Map<String, dynamic> toJsonEdit() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['street'] = _street;
    map['street2'] = _street2;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

  @override
  String toString() {
    return 'DeliveryLocation{_id: $_id, _name: $_name, _companyName: $_companyName, _completeName: $_completeName, _parentName: $_parentName, _phone: $_phone, _mobile: $_mobile, _email: $_email, _street: $_street, _street2: $_street2, _tz: $_tz, _city: $_city, _government: $_government, _countryName: $_countryName, _latitude: $_latitude, _longitude: $_longitude}';
  }
}
