import 'package:e_commerce_with_odoo/core/model/model.dart';

class Category with Model {
  int? _id;
  String? _name;
  String? _image;

  Category({int? id, String? name, String? image})
      : _id = id,
        _name = name,
        _image = image;

  int get id => _id ?? 0;

  String get name => _name ?? '';

  String get image => _image ?? '';

  Category.fromJson(Map<String, dynamic> json) {
    _id = intFromJson(json, 'id');
    _name = stringFromJson(json, 'name');
    _image = stringFromJson(json, 'image');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (_id != null) data['id'] = _id;
    if (_name != null) data['name'] = _name;
    if (_image != null) data['image'] = _image;
    return data;
  }

  @override
  String toString() {
    return 'Category(id: $_id, name: $_name, image: $_image)';
  }
}
