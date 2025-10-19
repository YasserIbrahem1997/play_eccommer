import 'result.dart';

class SearchProductModel {
  SearchProductModel({
    String? jsonrpc,
    dynamic id,
    Result? result,
  }) {
    _jsonrpc = jsonrpc;
    _id = id;
    _result = result;
  }

  SearchProductModel.fromJson(dynamic json) {
    _jsonrpc = json['jsonrpc'];
    _id = json['id'];
    _result = json['result'] != null ? Result.fromJson(json['result']) : null;
  }

  String? _jsonrpc;
  dynamic _id;
  Result? _result;

  String? get jsonrpc => _jsonrpc;

  dynamic get id => _id;

  Result? get result => _result;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['jsonrpc'] = _jsonrpc;
    map['id'] = _id;
    if (_result != null) {
      map['result'] = _result?.toJson();
    }
    return map;
  }
}
