class ChatProfileModel {
  ChatProfileModel({String? status, String? message, List<ChatProfileData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  ChatProfileModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(ChatProfileData.fromJson(v));
      });
    }
  }

  String? _status;
  String? _message;
  List<ChatProfileData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<ChatProfileData>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

// ---------------------- ChatProfileData ----------------------

class ChatProfileData {
  ChatProfileData({String? id, String? name, String? gender, String? bornDate, String? bornTime, BornPlace? bornPlace, String? createdAt}) {
    _id = id;
    _name = name;
    _gender = gender;
    _bornDate = bornDate;
    _bornTime = bornTime;
    _bornPlace = bornPlace;
    _createdAt = createdAt;
  }

  ChatProfileData.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _gender = json['gender'];
    _bornDate = json['bornDate'];
    _bornTime = json['bornTime'];
    _bornPlace = json['bornPlace'] != null ? BornPlace.fromJson(json['bornPlace']) : null;
    _createdAt = json['createdAt'];
  }

  String? _id;
  String? _name;
  String? _gender;
  String? _bornDate;
  String? _bornTime;
  BornPlace? _bornPlace;
  String? _createdAt;

  String? get id => _id;
  String? get name => _name;
  String? get gender => _gender;
  String? get bornDate => _bornDate;
  String? get bornTime => _bornTime;
  BornPlace? get bornPlace => _bornPlace;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['gender'] = _gender;
    map['bornDate'] = _bornDate;
    map['bornTime'] = _bornTime;
    if (_bornPlace != null) {
      map['bornPlace'] = _bornPlace?.toJson();
    }
    map['createdAt'] = _createdAt;
    return map;
  }
}

// ---------------------- BornPlace ----------------------

class BornPlace {
  BornPlace({String? city}) {
    _city = city;
  }

  BornPlace.fromJson(dynamic json) {
    _city = json['city'];
  }

  String? _city;

  String? get city => _city;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['city'] = _city;
    return map;
  }
}
