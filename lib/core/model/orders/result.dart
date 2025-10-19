import 'package:e_commerce_with_odoo/core/model/model.dart';

import 'Products.dart';

class Result with Model {
  int? _id;
  String? _name;
  String? _dateOrder;
  int? _partnerId;
  String? _partnerName;
  String? _state;
  String? _locationName;
  String? _locationStreet1;
  String? _locationStreet2;
  String? _branch;
  double? _priceTotal;
  double? _amountUntaxed;
  double? _amountTax;
  List<Products>? _products;

  Result({
    int? id,
    String? name,
    String? dateOrder,
    int? partnerId,
    String? partnerName,
    String? state,
    String? locationName,
    String? locationStreet1,
    String? locationStreet2,
    String? branch,
    double? priceTotal,
    double? amountUntaxed,
    double? amountTax,
    List<Products>? products,
  }) {
    _id = id;
    _name = name;
    _dateOrder = dateOrder;
    _partnerId = partnerId;
    _partnerName = partnerName;
    _state = state;
    _locationName = locationName;
    _locationStreet1 = locationStreet1;
    _locationStreet2 = locationStreet2;
    _branch = branch;
    _priceTotal = priceTotal;
    _amountUntaxed = amountUntaxed;
    _amountTax = amountTax;
    _products = products;
  }

  int get id => _id ?? 0;

  String get name => _name ?? '';

  String get dateOrder => _dateOrder ?? '';

  int get partnerId => _partnerId ?? 0;

  String get partnerName => _partnerName ?? '';

  String get state => _state ?? '';

  String get locationName => _locationName ?? '';

  String get locationStreet1 => _locationStreet1 ?? '';

  String get locationStreet2 => _locationStreet2 ?? '';

  String get branch => _branch ?? '';

  double get priceTotal => _priceTotal ?? 0.0;

  double get amountTax => _amountTax ?? 0.0;

  double get amountUntaxed => _amountUntaxed ?? 0.0;

  List<Products> get products => _products ?? [];

  Result.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _name = stringFromJson(json, 'name');
    _dateOrder = stringFromJson(json, 'date_order');
    _partnerId = intFromJson(json, 'partner_id');
    _partnerName = stringFromJson(json, 'partner_name');
    _state = stringFromJson(json, 'state');
    _locationName = stringFromJson(json, 'location_name');
    _locationStreet1 = stringFromJson(json, 'location_street1');
    _locationStreet2 = stringFromJson(json, 'location_street2');
    _branch = stringFromJson(json, 'branch');
    _priceTotal = doubleFromJson(json, 'price_total');
    _amountTax = doubleFromJson(json, 'amount_tax');
    _amountUntaxed = doubleFromJson(json, 'amount_untaxed');
    _products = listFromJson<Products>(
      json,
      'products',
      (value) => Products.fromJson(value!),
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['date_order'] = _dateOrder;
    map['partner_id'] = _partnerId;
    map['partner_name'] = _partnerName;
    map['state'] = _state;
    map['location_name'] = _locationName;
    map['location_street1'] = _locationStreet1;
    map['location_street2'] = _locationStreet2;
    map['branch'] = _branch;
    map['price_total'] = _priceTotal;
    return map;
  }
}
