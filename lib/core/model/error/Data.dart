class Data {
  Data({
    String? name,
    String? message,
    List<String>? arguments,
  }) {
    _name = name;
    _message = message;
    _arguments = arguments;
  }

  Data.fromJson(dynamic json) {
    _name = json['name'];
    _message = json['message'];
    _arguments =
        json['arguments'] != null ? json['arguments'].cast<String>() : [];
  }

  String? _name;
  String? _message;
  List<String>? _arguments;

  String? get name => _name;

  String? get message => _message;

  List<String>? get arguments => _arguments;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['message'] = _message;
    map['arguments'] = _arguments;
    return map;
  }
}
