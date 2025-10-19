import 'package:e_commerce_with_odoo/core/model/branch/number_amount_distance_model.dart';
import 'package:e_commerce_with_odoo/core/model/model.dart';

import 'branches.dart';

class Result with Model {
  List<NumberAmountDistanceModel>? _numberAmountDistance;
  List<Branches>? _branches;
  String? _error;

  Result({
    List<NumberAmountDistanceModel>? numberAmountDistance,
    List<Branches>? branches,
    String? error,
  }) {
    _numberAmountDistance = numberAmountDistance;
    _branches = branches;
    _error = error;
  }

  List<NumberAmountDistanceModel> get numberAmountDistance =>
      _numberAmountDistance ?? [];

  List<Branches> get branches => _branches ?? [];

  String get error => _error ?? '';

  Result.fromJson(dynamic json) {
    _numberAmountDistance = listFromJson<NumberAmountDistanceModel>(
        json,
        'number_amount_distance',
        (value) => NumberAmountDistanceModel.fromJson(value!));
    _branches = listFromJson<Branches>(
        json, 'branches', (value) => Branches.fromJson(value!));
    _error = stringFromJson(json, 'error');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_numberAmountDistance != null) {
      map['number_amount_distance'] =
          _numberAmountDistance?.map((v) => v.toJson()).toList();
    }
    if (_branches != null) {
      map['branches'] = _branches?.map((v) => v.toJson()).toList();
    }
    if (_error != null) {
      map['error'] = _error;
    }
    return map;
  }

  @override
  String toString() {
    return 'Result{_branches: $_branches, _error: $_error}';
  }
}
