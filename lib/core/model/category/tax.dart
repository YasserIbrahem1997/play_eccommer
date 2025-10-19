import '../model.dart';

class Tax with Model {
  int? _id;
  String? _name;
  double? _amount;

  Tax({int? id, String? name, double? amount}) {
    _id = id;
    _name = name;
    _amount = amount;
  }

  int get id => _id ?? 0;

  String get name => _name ?? '';

  double get amount => _amount ?? 0.0;

  Tax.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _name = stringFromJson(json, 'name');
    _amount = doubleFromJson(json, 'amount');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['amount'] = _amount;
    return map;
  }

  @override
  String toString() {
    return 'Tax{_id: $_id, _name: $_name, _amount: $_amount}';
  }
}
