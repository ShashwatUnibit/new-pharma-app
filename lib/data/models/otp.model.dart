class OtpModel {
  OtpModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  OtpModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  Data? _data;

  String? get status => _status;
  String? get message => _message;
  Data? get data => _data;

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

class Data {
  Data({String? otpId, String? context}) {
    _otpId = otpId;
    _context = context;
  }

  Data.fromJson(dynamic json) {
    _otpId = json['otpId'];
    _context = json['context'];
  }
  String? _otpId;
  String? _context;

  String? get otpId => _otpId;
  String? get context => _context;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otpId'] = _otpId;
    map['context'] = _context;
    return map;
  }
}
