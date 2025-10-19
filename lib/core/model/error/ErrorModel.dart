import '../error/Error.dart';

class ErrorModel {
  ErrorModel({
    String? jsonrpc,
    dynamic id,
    Error? error,
  }) {
    _jsonrpc = jsonrpc;
    _id = id;
    _error = error;
  }

  ErrorModel.fromJson(dynamic json) {
    _jsonrpc = json['jsonrpc'];
    _id = json['id'];
    _error = json['error'] != null ? Error.fromJson(json['error']) : null;
  }

  String? _jsonrpc;
  dynamic _id;
  Error? _error;

  String? get jsonrpc => _jsonrpc;

  dynamic get id => _id;

  Error? get error => _error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['jsonrpc'] = _jsonrpc;
    map['id'] = _id;
    if (_error != null) {
      map['error'] = _error?.toJson();
    }
    return map;
  }
}
