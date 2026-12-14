class AddressModel {
  AddressModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  AddressModel.fromJson(dynamic json) {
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
  Data({List<AddressData>? addresses, Pagination? pagination}) {
    _addresses = addresses;
    _pagination = pagination;
  }

  Data.fromJson(dynamic json) {
    if (json['addresses'] != null) {
      _addresses = [];
      json['addresses'].forEach((v) {
        _addresses?.add(AddressData.fromJson(v));
      });
    }
    _pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }
  List<AddressData>? _addresses;
  Pagination? _pagination;

  List<AddressData>? get addresses => _addresses;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_addresses != null) {
      map['addresses'] = _addresses?.map((v) => v.toJson()).toList();
    }
    if (_pagination != null) {
      map['pagination'] = _pagination?.toJson();
    }
    return map;
  }
}

class Pagination {
  Pagination({num? total, num? page, num? limit, num? pages}) {
    _total = total;
    _page = page;
    _limit = limit;
    _pages = pages;
  }

  Pagination.fromJson(dynamic json) {
    _total = json['total'];
    _page = json['page'];
    _limit = json['limit'];
    _pages = json['pages'];
  }
  num? _total;
  num? _page;
  num? _limit;
  num? _pages;

  num? get total => _total;
  num? get page => _page;
  num? get limit => _limit;
  num? get pages => _pages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = _total;
    map['page'] = _page;
    map['limit'] = _limit;
    map['pages'] = _pages;
    return map;
  }
}

class AddressData {
  AddressData({
    String? id,
    String? userId,
    String? addressCategory,
    String? fullName,
    String? mobile,
    String? completeAddress,
    String? landmark,
    String? city,
    String? state,
    String? pinCode,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
    bool? isDefault,
  }) {
    _id = id;
    _userId = userId;
    _addressCategory = addressCategory;
    _fullName = fullName;
    _mobile = mobile;
    _completeAddress = completeAddress;
    _landmark = landmark;
    _city = city;
    _state = state;
    _pinCode = pinCode;
    _isDeleted = isDeleted;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _isDefault = isDefault;
  }

  AddressData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _addressCategory = json['addressCategory'];
    _fullName = json['fullName'];
    _mobile = json['mobile'];
    _completeAddress = json['completeAddress'];
    _landmark = json['landmark'];
    _city = json['city'];
    _state = json['state'];
    _pinCode = json['pinCode'];
    _isDeleted = json['isDeleted'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _isDefault = json['isDefault'];
  }
  String? _id;
  String? _userId;
  String? _addressCategory;
  String? _fullName;
  String? _mobile;
  String? _completeAddress;
  String? _landmark;
  String? _city;
  String? _state;
  String? _pinCode;
  bool? _isDeleted;
  String? _createdAt;
  String? _updatedAt;
  bool? _isDefault;

  String? get id => _id;
  String? get userId => _userId;
  String? get addressCategory => _addressCategory;
  String? get fullName => _fullName;
  String? get mobile => _mobile;
  String? get completeAddress => _completeAddress;
  String? get landmark => _landmark;
  String? get city => _city;
  String? get state => _state;
  String? get pinCode => _pinCode;
  bool? get isDeleted => _isDeleted;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get isDefault => _isDefault;

  set setIsDefault(bool value) => _isDefault = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['addressCategory'] = _addressCategory;
    map['fullName'] = _fullName;
    map['mobile'] = _mobile;
    map['completeAddress'] = _completeAddress;
    map['landmark'] = _landmark;
    map['city'] = _city;
    map['state'] = _state;
    map['pinCode'] = _pinCode;
    map['isDeleted'] = _isDeleted;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['isDefault'] = _isDefault;
    return map;
  }
}