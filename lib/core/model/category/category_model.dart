import 'result.dart';

class CategoryModel {
  String? _jsonrpc;
  int? _id;
  Result? _result;

  CategoryModel({String? jsonrpc, int? id, Result? result})
      : _jsonrpc = jsonrpc,
        _id = id,
        _result = result;

  String? get jsonrpc => _jsonrpc;

  int? get id => _id;

  Result? get result => _result;

  CategoryModel.fromJson(dynamic json) {
    _jsonrpc = json['jsonrpc'];
    _id = json['id'];
    _result = json['result'] != null ? Result.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['jsonrpc'] = _jsonrpc;
    map['id'] = _id;
    if (_result != null) {
      map['result'] = _result?.toJson();
    }
    return map;
  }

  @override
  String toString() {
    return 'RpcResponse(jsonrpc: $_jsonrpc, id: $_id, result: $_result)';
  }
}
