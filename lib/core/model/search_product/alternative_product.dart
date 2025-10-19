import 'package:e_commerce_with_odoo/core/model/model.dart';
import 'package:hive/hive.dart';

part 'alternative_product.g.dart';

@HiveType(typeId: 3)
class AlternativeProduct extends HiveObject with Model {
  @HiveField(0)
  int? _id;
  @HiveField(1)
  String? _nameEn;
  @HiveField(2)
  String? _nameAr;
  @HiveField(3)
  double? _price;
  @HiveField(4)
  bool? _outOfStock;
  @HiveField(5)
  String? _description;
  @HiveField(6)
  String? _image;

  AlternativeProduct({
    int? id,
    String? nameAr,
    String? nameEn,
    double? price,
    bool? outOfStock,
    String? description,
    String? image,
  })  : _id = id,
        _nameAr = nameAr,
        _nameEn = nameEn,
        _price = price,
        _outOfStock = outOfStock,
        _description = description,
        _image = image;

  int? get id => _id;

  String? get nameAr => _nameAr;

  String? get nameEn => _nameEn;

  double? get price => _price;

  bool? get outOfStock => _outOfStock;

  String? get description => _description;

  String? get image => _image;

  AlternativeProduct.fromJson(Map<String, dynamic> json) {
    _id = intFromJson(json, 'id');
    _nameAr = stringFromJson(json, 'name_ar');
    _nameEn = stringFromJson(json, 'name_en');
    _price = doubleFromJson(json, 'price');
    _outOfStock = boolFromJson(json, 'out_of_stock');
    _description = stringFromJson(json, 'description');
    _image = stringFromJson(json, 'image');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (_id != null) data['id'] = _id;
    if (_nameAr != null) data['name_ar'] = _nameAr;
    if (_nameEn != null) data['name_en'] = _nameEn;
    if (_price != null) data['price'] = _price;
    if (_outOfStock != null) data['out_of_stock'] = _outOfStock;
    if (_description != null) data['description'] = _description;
    if (_image != null) data['image'] = _image;
    return data;
  }

  @override
  String toString() {
    return 'AlternativeProduct(id: $_id, nameAr: $_nameAr, nameEn: $_nameEn, price: $_price, outOfStock: $_outOfStock, description: $_description, image: $_image)';
  }
}
