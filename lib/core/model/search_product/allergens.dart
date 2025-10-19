import 'package:e_commerce_with_odoo/core/model/model.dart';
import 'package:hive/hive.dart';

part 'allergens.g.dart';

@HiveType(typeId: 4)
class Allergens extends HiveObject with Model {
  @HiveField(0)
  int? _id;
  @HiveField(1)
  String? _nameEn;
  @HiveField(2)
  String? _nameAr;
  @HiveField(3)
  String? _image;

  Allergens({
    int? id,
    String? nameAr,
    String? nameEn,
    String? image,
  })  : _id = id,
        _nameAr = nameAr,
        _nameEn = nameEn,
        _image = image;

  int get id => _id ?? 0;

  String get nameAr => _nameAr ?? '';

  String get nameEn => _nameEn ?? '';

  String get image => _image ?? '';

  Allergens.fromJson(Map<String, dynamic> json) {
    _id = intFromJson(json, 'id');
    _nameAr = stringFromJson(json, 'name_ar');
    _nameEn = stringFromJson(json, 'name_en');
    _image = stringFromJson(json, 'image');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (_id != null) data['id'] = _id;
    if (_nameAr != null) data['name_ar'] = _nameAr;
    if (_nameEn != null) data['name_en'] = _nameEn;
    if (_image != null) data['image'] = _image;
    return data;
  }

  @override
  String toString() {
    return 'AlternativeProduct(id: $_id, nameAr: $_nameAr, nameEn: $_nameEn, image: $_image)';
  }
}
