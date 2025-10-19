import 'result.dart';
import '../error/error.dart';

class DeliveryLocationCreateModel {
  DeliveryLocationCreateModel({
    String? jsonrpc,
    int? id,
    Error? error,
    Result? result,
  }) {
    _jsonrpc = jsonrpc;
    _id = id;
    _result = result;
    _error = error;
  }

  DeliveryLocationCreateModel.fromJson(dynamic json) {
    _jsonrpc = json['jsonrpc'];
    _id = json['id'];
    _result = json['result'] != null ? Result.fromJson(json['result']) : null;
    _error = json['error'] != null ? Error.fromJson(json['error']) : null;
  }

  String? _jsonrpc;
  int? _id;
  Result? _result;
  Error? _error;

  String? get jsonrpc => _jsonrpc;

  int? get id => _id;

  Result? get result => _result;

  Error? get error => _error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['jsonrpc'] = _jsonrpc;
    map['id'] = _id;
    if (_result != null) {
      map['result'] = _result?.toJson();
    }
    if (_error != null) {
      map['error'] = _error?.toJson();
    }
    return map;
  }
}
