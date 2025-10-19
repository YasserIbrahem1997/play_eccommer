import 'package:e_commerce_with_odoo/core/model/category/tax.dart';
import 'package:e_commerce_with_odoo/core/model/model.dart';

import 'Categories.dart';

class Result with Model {
  List<Categories>? _categories;
  List<Categories>? _banners;
  String? _companyImage;
  Tax? _tax;
  double? _loyalty;

  Result({
    List<Categories>? categories,
    List<Categories>? banners,
    String? companyImage,
    Tax? tax,
    double? loyalty,
  }) {
    _categories = categories;
    _banners = banners;
    _companyImage = companyImage;
    _tax = tax;
    _loyalty = loyalty;
  }

  List<Categories> get categories => _categories ?? [];

  List<Categories> get banners => _banners ?? [];

  String get companyImage => _companyImage ?? '';

  Tax get tax => _tax ?? Tax();

  double get loyalty => _loyalty ?? 0.0;

  Result.fromJson(dynamic json) {
    _categories = listFromJson<Categories>(
      json,
      'categories',
      (value) => Categories.fromJson(value!),
    );
    _banners = listFromJson<Categories>(
      json,
      'banners',
      (value) => Categories.fromJson(value!),
    );
    _companyImage = stringFromJson(json, 'company_image');
    _tax = objectFromJson<Tax>(json, 'tax', (value) => Tax.fromJson(value!));
    _loyalty = doubleFromJson(json, 'loyalty');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_categories != null) {
      map['categories'] = _categories?.map((v) => v.toJson()).toList();
    }
    if (_banners != null) {
      map['banners'] = _banners?.map((v) => v.toJson()).toList();
    }
    map['company_image'] = _companyImage;
    if (_tax != null) {
      map['tax'] = _tax?.toJson();
    }
    map['loyalty'] = _loyalty;
    return map;
  }

  @override
  String toString() {
    return 'Result(categories: $_categories, banners: $_banners, _companyImage: $_companyImage, _tax: $_tax, _loyalty: $_loyalty)';
  }
}
