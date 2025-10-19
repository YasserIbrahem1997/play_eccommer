import 'package:e_commerce_with_odoo/core/model/model.dart';

class NumberAmountDistanceModel with Model {
  int? _id;
  int? _number;
  double? _amount;

  NumberAmountDistanceModel({
    int? id,
    int? number,
    double? amount,
  }) {
    _id = id;
    _number = number;
    _amount = amount;
  }

  int get id => _id ?? 0;

  int get number => _number ?? 0;

  double get amount => _amount ?? 0.0;

  NumberAmountDistanceModel.fromJson(dynamic json) {
    _id = intFromJson(json, 'id');
    _number = intFromJson(json, 'number');
    _amount = doubleFromJson(json, 'amount');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['number'] = _number;
    map['amount'] = _amount;
    return map;
  }

  @override
  String toString() {
    return 'Result{_id: $_id, _number: $_number, _amount: $_amount}';
  }
}
