import 'Result.dart';

class OrdersModel {
  OrdersModel({
    String? jsonrpc,
    dynamic id,
    List<Result>? result,
  }) {
    _jsonrpc = jsonrpc;
    _id = id;
    _result = result;
  }

  OrdersModel.fromJson(dynamic json) {
    _jsonrpc = json['jsonrpc'];
    _id = json['id'];
    if (json['result'] != null) {
      _result = [];
      json['result'].forEach((v) {
        _result?.add(Result.fromJson(v));
      });
    }
  }

  String? _jsonrpc;
  dynamic _id;
  List<Result>? _result;

  String? get jsonrpc => _jsonrpc;

  dynamic get id => _id;

  List<Result>? get result => _result;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['jsonrpc'] = _jsonrpc;
    map['id'] = _id;
    if (_result != null) {
      map['result'] = _result?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
