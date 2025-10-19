import 'package:e_commerce_with_odoo/core/model/search_product/allergens.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/alternative_product.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/natural_info.dart';
import 'package:hive/hive.dart';

import '../model.dart';

part 'product.g.dart';

@HiveType(typeId: 1)
class Product extends HiveObject with Model {
  @HiveField(0)
  int? _id;
  @HiveField(1)
  String? _nameEn;
  @HiveField(2)
  String? _nameAr;
  @HiveField(3)
  double? _price;
  @HiveField(4)
  String? _typeQuantity;
  @HiveField(5)
  int? _count;
  @HiveField(6)
  double? _total;
  @HiveField(7)
  bool? _isFavorite;
  @HiveField(8)
  String? _image;
  @HiveField(9)
  bool? _outOfStock;
  @HiveField(10)
  String? _description;
  @HiveField(11)
  List<AlternativeProduct>? _alternativeProducts;
  @HiveField(12)
  List<Allergens>? _allergens;
  @HiveField(13)
  bool? _isUnit;
  @HiveField(14)
  double? _quantity;
  @HiveField(15)
  List<NaturalInfo>? _naturalInfo;

  Product({
    int? id,
    String? nameAr,
    String? nameEn,
    double? price,
    String? typeQuantity,
    int? count,
    double? total,
    bool? isFavorite,
    String? image,
    bool? outOfStock,
    String? description,
    List<AlternativeProduct>? alternativeProducts,
    List<Allergens>? allergens,
    bool? isUnit,
    double? quantity,
    List<NaturalInfo>? naturalInfo,
  }) {
    _id = id;
    _nameAr = nameAr;
    _nameEn = nameEn;
    _price = price;
    _typeQuantity = typeQuantity;
    _count = count;
    _total = total;
    _isFavorite = isFavorite;
    _image = image;
    _outOfStock = outOfStock;
    _description = description;
    _alternativeProducts = alternativeProducts;
    _allergens = allergens;
    _isUnit = isUnit;
    _quantity = quantity;
    _naturalInfo = naturalInfo;
  }

  Product.fromJson(Map<String, dynamic>? json) {
    _id = intFromJson(json, 'id');
    _nameAr = stringFromJson(json, 'name_ar');
    _nameEn = stringFromJson(json, 'name_en');
    _price = doubleFromJson(json, 'price');
    _isFavorite = boolFromJson(json, 'is_favorite');
    _outOfStock = boolFromJson(json, 'out_of_stock');
    _description = stringFromJson(json, 'description');
    _alternativeProducts = listFromJson<AlternativeProduct>(
      json,
      'alternative_product',
      (value) => AlternativeProduct.fromJson(value!),
    );
    _image = stringFromJson(json, 'image');
    _allergens = listFromJson<Allergens>(
      json,
      'allergens',
      (value) => Allergens.fromJson(value!),
    );
    _isUnit = boolFromJson(json, 'is_unit');
    _naturalInfo = listFromJson<NaturalInfo>(
      json,
      'natural_info',
      (value) => NaturalInfo.fromJson(value!),
    );
  }

  int get id => _id ?? 0;

  String get nameAr => _nameAr ?? '';

  String get nameEn => _nameEn ?? '';

  double get price => _price ?? 0.0;

  String get typeQuantity => _typeQuantity ?? '';

  int get count => _count ?? 0;

  double get total => _total ?? 0.0;

  bool get isFavorite => _isFavorite ?? false;

  String get image => _image ?? '';

  bool get outOfStock => _outOfStock ?? false;

  String get description => _description ?? '';

  List<AlternativeProduct> get alternativeProducts =>
      _alternativeProducts ?? [];

  List<Allergens> get allergens => _allergens ?? [];

  bool get isUnit => _isUnit ?? false;

  double get quantity => _quantity ?? 0.0;

  List<NaturalInfo> get naturalInfo => _naturalInfo ?? [];

  set setFavorite(bool value) {
    _isFavorite = value;
  }

  set setCount(int value) {
    _count = value;
  }

  set setTotal(double value) {
    _total = value;
  }

  @override
  String toString() {
    return 'Product{_id: $_id, _nameEn: $_nameEn, _nameAr: $_nameAr, _price: $_price, _typeQuantity: $_typeQuantity, _count: $_count, _total: $_total, _isFavorite: $_isFavorite, _image: $_image, _outOfStock: $_outOfStock, _description: $_description, _alternativeProducts: $_alternativeProducts, _allergens: $_allergens, _isUnit: $_isUnit, _quantity: $_quantity, _naturalInfo: $_naturalInfo}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          _id == other._id &&
          count == other.count &&
          typeQuantity == other.typeQuantity;

  @override
  int get hashCode => Object.hash(_id, count, typeQuantity);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map["id"] = _id;
    map["name_ar"] = _nameAr;
    map["name_en"] = _nameEn;
    map['price'] = _price;
    map['type_quantity'] = _typeQuantity;
    map['count'] = _count;
    map['is_favorite'] = _isFavorite;
    map['image'] = _image;
    map['out_of_stock'] = _outOfStock;
    map['description'] = _description;
    map['is_unit'] = _isUnit;
    map['alternative_product'] = _alternativeProducts;
    map['allergens'] = _allergens;
    map['natural_info'] = _naturalInfo;
    return map;
  }
}
