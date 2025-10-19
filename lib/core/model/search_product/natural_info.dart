import 'package:hive/hive.dart';

import '../model.dart';

part 'natural_info.g.dart';

@HiveType(typeId: 2)
class NaturalInfo extends HiveObject with Model {
  @HiveField(0)
  int? _id;
  @HiveField(1)
  String? _nameEn;
  @HiveField(2)
  String? _nameAr;
  @HiveField(3)
  int? _calories;

  NaturalInfo({int? id, String? nameAr, String? nameEn, int? calories}) {
    _id = id;
    _nameAr = nameAr;
    _nameEn = nameEn;
    _calories = calories;
  }

  int get id => _id ?? 0;

  String get nameAr => _nameAr ?? '';

  String get nameEn => _nameEn ?? '';

  int get calories => _calories ?? 0;

  NaturalInfo.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _nameAr = stringFromJson(json, 'name_ar');
    _nameEn = stringFromJson(json, 'name_en');
    _calories = intFromJson(json, 'calories');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name_ar'] = _nameAr;
    map['name_en'] = _nameEn;
    map['calories'] = _calories;
    return map;
  }
}
