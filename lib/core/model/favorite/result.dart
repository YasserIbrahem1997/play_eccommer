import 'package:e_commerce_with_odoo/core/model/model.dart';

class Result with Model {
  String? _status;
  bool? _isFavorite;
  String? _type;
  String? _error;

  Result({
    String? status,
    bool? isFavorite,
    String? type,
    String? error,
  }) {
    _status = status;
    _isFavorite = isFavorite;
    _type = type;
    _error = error;
  }

  String get status => _status ?? '';

  bool get isFavorite => _isFavorite ?? false;

  String get type => _type ?? '';

  String get error => _error ?? '';

  @override
  String toString() {
    return 'Result{_status: $_status, _isFavorite: $_isFavorite, _type: $_type, _error: $_error}';
  }

  Result.fromJson(dynamic json) {
    _status = stringFromJson(json, 'status');
    _isFavorite = boolFromJson(json, 'is_favorite');
    _type = stringFromJson(json, 'type');
    _error = stringFromJson(json, 'error');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['is_favorite'] = _isFavorite;
    map['type'] = _type;
    map['error'] = _error;
    return map;
  }
}
