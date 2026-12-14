class LoginModel {
  LoginModel({String? status, String? message, LoginData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  LoginModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? LoginData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  LoginData? _data;

  String? get status => _status;
  String? get message => _message;
  LoginData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

class LoginData {
  LoginData({String? password, String? userId}) {
    _password = password;
    _userId = userId;
  }

  LoginData.fromJson(dynamic json) {
    _password = json['password'];
    _userId = json['userId'];
  }
  String? _password;
  String? _userId;

  String? get password => _password;
  String? get userId => _userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['password'] = _password;
    map['userId'] = _userId;
    return map;
  }
}
