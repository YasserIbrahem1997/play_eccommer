import 'package:e_commerce_with_odoo/core/model/favorite/result.dart';

class FavoriteModel {
  FavoriteModel({
    Result? result,
  }) {
    _result = result;
  }

  FavoriteModel.fromJson(dynamic json) {
    _result = json['result'] != null ? Result.fromJson(json['result']) : null;
  }

  Result? _result;

  Result? get result => _result;

  @override
  String toString() {
    return 'FavoriteModel{_result: $_result}';
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_result != null) {
      map['result'] = _result?.toJson();
    }
    return map;
  }
}
