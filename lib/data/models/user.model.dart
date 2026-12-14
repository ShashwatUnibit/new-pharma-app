class UserModel {
  UserModel({String? status, String? message, UserData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  UserModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  UserData? _data;

  String? get status => _status;
  String? get message => _message;
  UserData? get data => _data;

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

class UserData {
  UserData({String? id, String? loginType, String? password, String? username, String? mobile, String? gender, num? wallet, String? dateOfBirth, String? email, String? profilePicture}) {
    _id = id;
    _loginType = loginType;
    _password = password;
    _username = username;
    _mobile = mobile;
    _gender = gender;
    _wallet = wallet;
    _dateOfBirth = dateOfBirth;
    _email = email;
    _profilePicture = profilePicture;
  }

  UserData.fromJson(dynamic json) {
    _id = json['userId'] ?? json['_id'];
    _loginType = json['loginType'];
    _password = json['password'];
    _username = json['name'] ?? json['username'];
    _mobile = json['mobile'];
    _gender = json['gender'];
    _wallet = json['wallet'];
    _dateOfBirth = json['dateOfBirth'];
    _email = json['email'];
    _profilePicture = json['profilePicture'] ?? json['image'] ?? json['avatar'] ?? json['profileImage'];
  }
  String? _id;
  String? _loginType;
  String? _password;
  String? _username;
  String? _mobile;
  String? _gender;
  num? _wallet;
  String? _dateOfBirth;
  String? _email;
  String? _profilePicture;

  String? get id => _id;
  String? get loginType => _loginType;
  String? get password => _password;
  String? get username => _username;
  String? get mobile => _mobile;
  String? get gender => _gender;
  num? get wallet => _wallet;
  String? get dateOfBirth => _dateOfBirth;
  String? get email => _email;
  String? get profilePicture => _profilePicture;

  set setWallet(num value) => _wallet = value;
  set profilePicture(String? value) => _profilePicture = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['loginType'] = _loginType;
    map['password'] = _password;
    map['username'] = _username;
    map['mobile'] = _mobile;
    map['gender'] = _gender;
    map['wallet'] = _wallet;
    map['dateOfBirth'] = _dateOfBirth;
    map['email'] = _email;
    map['profilePicture'] = _profilePicture;
    return map;
  }
}
