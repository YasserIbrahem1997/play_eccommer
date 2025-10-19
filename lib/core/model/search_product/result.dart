import 'package:e_commerce_with_odoo/core/model/search_product/product.dart';
import 'package:e_commerce_with_odoo/core/model/model.dart';

import 'Pagination.dart';

class Result with Model {
  String? _status;
  List<Product>? _product;
  Pagination? _pagination;

  Result({
    String? status,
    List<Product>? product,
    Pagination? pagination,
  }) {
    _status = status;
    _product = product;
    _pagination = pagination;
  }

  Result.fromJson(dynamic json) {
    _status = stringFromJson(json, 'status');
    _product = listFromJson<Product>(
        json, 'product', (value) => Product.fromJson(value!));
    _pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  String get status => _status ?? '';

  List<Product> get product => _product ?? [];

  Pagination get pagination => _pagination ?? Pagination();

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    if (_product != null) {
      map['product'] = _product?.map((v) => v.toJson()).toList();
    }
    if (_pagination != null) {
      map['pagination'] = _pagination?.toJson();
    }
    return map;
  }
}
