import 'package:e_commerce_with_odoo/core/model/model.dart';

class Products with Model {
  int? _id;
  String? _nameAr;
  String? _nameEn;
  double? _priceUnit;
  double? _quantity;
  double? _priceTotal;
  String? _tax;
  double? _taxAmount;
  double? _priceSubtotal;
  bool? _isUnit;

  Products({
    int? id,
    String? nameAr,
    String? nameEn,
    double? priceUnit,
    double? quantity,
    double? priceTotal,
    String? tax,
    double? priceSubtotal,
    double? taxAmount,
    bool? isUnit,
  }) {
    _id = id;
    _nameAr = nameAr;
    _nameEn = nameEn;
    _priceUnit = priceUnit;
    _quantity = quantity;
    _priceTotal = priceTotal;
    _tax = tax;
    _taxAmount = taxAmount;
    _priceSubtotal = priceSubtotal;
    _isUnit = isUnit;
  }

  int get id => _id ?? 0;

  String get nameAr => _nameAr ?? '';

  String get nameEn => _nameEn ?? '';

  double get priceUnit => _priceUnit ?? 0.0;

  double get quantity => _quantity ?? 0.0;

  double get priceTotal => _priceTotal ?? 0.0;

  String get tax => _tax ?? '';

  double get taxAmount => _taxAmount ?? 0.0;

  double get priceSubtotal => _priceSubtotal ?? 0.0;

  bool get isUnit => _isUnit ?? false;

  Products.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _nameAr = stringFromJson(json, 'name_ar');
    _nameEn = stringFromJson(json, 'name_en');
    _priceUnit = doubleFromJson(json, 'price_unit');
    _quantity = doubleFromJson(json, 'quantity');
    _priceTotal = doubleFromJson(json, 'price_total');
    _tax = stringFromJson(json, 'tax');
    _taxAmount = doubleFromJson(json, 'tax_amount');
    _priceSubtotal = doubleFromJson(json, 'price_subtotal');
    _isUnit = boolFromJson(json, 'is_unit');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name_ar'] = _nameAr;
    map['name_en'] = _nameEn;
    map['price_unit'] = _priceUnit;
    map['quantity'] = _quantity;
    map['price_total'] = _priceTotal;
    map['tax'] = _tax;
    map['tax_amount'] = _taxAmount;
    map['price_subtotal'] = _priceSubtotal;
    return map;
  }

  @override
  String toString() {
    return 'Products{_id: $_id, _nameAr: $_nameAr, _nameEn: $_nameEn, _priceUnit: $_priceUnit, _quantity: $_quantity, _priceTotal: $_priceTotal, _tax: $_tax, _taxAmount: $_taxAmount, _priceSubtotal: $_priceSubtotal, _isUnit: $_isUnit}';
  }
}
