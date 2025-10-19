import '../model.dart';

class Result with Model {
  int? _userId;
  String? _username;
  int? _partnerId;
  String? _phone;
  String? _userImage;
  int? _companyId;
  String? _companyName;
  bool? _auth;
  String? _password;
  int? _hours;
  String? _type;
  String? _error;
  double? _loyalty;

  Result({
    int? partnerId,
    int? userId,
    String? username,
    String? phone,
    String? userImage,
    int? companyId,
    String? companyName,
    bool? auth,
    String? type,
    String? error,
    double? loyalty,
  }) {
    _partnerId = partnerId;
    _userId = userId;
    _username = username;
    _phone = phone;
    _userImage = userImage;
    _companyId = companyId;
    _companyName = companyName;
    _auth = auth;
    _type = type;
    _error = error;
    _loyalty = loyalty;
  }

  String? get type => _type;

  String? get error => _error;

  int get userId => _userId ?? 0;

  int get partnerId => _partnerId ?? 0;

  String get phone => _phone ?? '';

  String get username => _username ?? '';

  String get userImage => _userImage ?? '';

  int get companyId => _companyId ?? 0;

  String get companyName => _companyName ?? '';

  bool get auth => _auth ?? false;

  String get password => _password ?? '';

  int get hours => _hours ?? 2;

  double get loyalty => _loyalty ?? 0.0;

  set setEmployeeId(int? value) {
    _partnerId = value;
  }

  set setImage(String? value) {
    _userImage = value;
  }

  set setPhone(String? value) {
    _phone = value;
  }

  set setPassword(String? value) {
    _password = value;
  }

  set setName(String? value) {
    _username = value;
  }

  set setHours(int? value) {
    _hours = value;
  }

  set setAuth(bool? value) {
    _auth = value;
  }

  Result.fromJson(Map<String, dynamic>? json) {
    _partnerId = intFromJson(json, 'partner_id');
    _userId = intFromJson(json, 'user_id');
    _username = stringFromJson(json, 'user_name');
    _phone = stringFromJson(json, 'phone');
    _userImage = stringFromJson(json, 'user_image');
    _companyId = intFromJson(json, 'company_id');
    _companyName = stringFromJson(json, 'company_name');
    _hours = intFromJson(json, 'hours');
    _type = stringFromJson(json, 'type');
    _error = stringFromJson(json, 'error');
    _auth = boolFromJson(json, 'auth');
    _loyalty = doubleFromJson(json, 'loyalty');
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map["partner_id"] = _partnerId;
    map['user_id'] = _userId;
    map['user_name'] = _username;
    map['phone'] = _phone;
    map['user_image'] = _userImage;
    map['company_id'] = _companyId;
    map['company_name'] = _companyName;
    map["hours"] = _hours;
    map['auth'] = _auth;
    return map;
  }

  Map<String, dynamic> toJsonLogin(
    String? token,
    String? deviceId,
    Map<String, dynamic> deviceInfo,
  ) {
    final map = <String, dynamic>{};
    map['login'] = _phone;
    if (_password != null && _password != '') {
      map['password'] = _password;
    }
    if (token != null) {
      map['token_fcm'] = token;
    }
    if (deviceId != null) {
      map['device_id'] = deviceId;
    }
    map['brand'] = deviceInfo['brand'];
    map['model'] = deviceInfo['model'];
    map['version'] = deviceInfo['version'];
    return map;
  }

  Map<String, dynamic> toJsonRegister(
    String? token,
    String? deviceId,
    Map<String, dynamic> deviceInfo,
  ) {
    final map = <String, dynamic>{};
    map['login'] = _phone;
    map['name'] = _username;
    if (_password != null && _password != '') {
      map['password'] = _password;
    }
    if (token != null) {
      map['token_fcm'] = token;
    }
    if (deviceId != null) {
      map['device_id'] = deviceId;
    }
    map['brand'] = deviceInfo['brand'];
    map['model'] = deviceInfo['model'];
    map['version'] = deviceInfo['version'];
    return map;
  }

  Map<String, dynamic> toJsonEditProfile() {
    final map = <String, dynamic>{};
    map['name'] = _username;
    map['phone'] = _phone;
    if (_userImage != null && _userImage != '') {
      map['image'] = _userImage;
    }
    return map;
  }

  @override
  String toString() {
    return 'Result{_userId: $_userId, _phone: $_phone, _username: $_username, _userImage: $_userImage, _partnerId: $_partnerId, _companyId: $_companyId, _companyName: $_companyName, _auth: $_auth, _password: $_password, _hours: $_hours, _error: $_error, _loyalty: $_loyalty}';
  }
}
