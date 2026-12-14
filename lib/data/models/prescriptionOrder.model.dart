class PrescriptionOrderModel {
  PrescriptionOrderModel({String? status, String? message, PrescriptionOrderData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  PrescriptionOrderModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? PrescriptionOrderData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  PrescriptionOrderData? _data;

  String? get status => _status;
  String? get message => _message;
  PrescriptionOrderData? get data => _data;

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

class PrescriptionOrderData {
  PrescriptionOrderData({
    String? id,
    String? userId,
    String? pid,
    List<String>? imgUrls,
    String? addressId,
    String? status,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
    String? rejectionReason,
    String? reviewedAt,
    String? reviewedBy,
  }) {
    _id = id;
    _userId = userId;
    _pid = pid;
    _imgUrls = imgUrls;
    _addressId = addressId;
    _status = status;
    _isDeleted = isDeleted;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _rejectionReason = rejectionReason;
    _reviewedAt = reviewedAt;
    _reviewedBy = reviewedBy;
  }

  PrescriptionOrderData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _pid = json['PID'];
    _imgUrls = json['imgUrls'] != null ? json['imgUrls'].cast<String>() : [];
    _addressId = json['addressId'];
    _status = json['status'];
    _isDeleted = json['isDeleted'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _rejectionReason = json['rejectionReason'];
    _reviewedAt = json['reviewedAt'];
    _reviewedBy = json['reviewedBy'];
  }
  String? _id;
  String? _userId;
  String? _pid;
  List<String>? _imgUrls;
  String? _addressId;
  String? _status;
  bool? _isDeleted;
  String? _createdAt;
  String? _updatedAt;
  String? _rejectionReason;
  String? _reviewedAt;
  String? _reviewedBy;

  String? get id => _id;
  String? get userId => _userId;
  String? get pid => _pid;
  List<String>? get imgUrls => _imgUrls;
  String? get addressId => _addressId;
  String? get status => _status;
  bool? get isDeleted => _isDeleted;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get rejectionReason => _rejectionReason;
  String? get reviewedAt => _reviewedAt;
  String? get reviewedBy => _reviewedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['PID'] = _pid;
    map['imgUrls'] = _imgUrls;
    map['addressId'] = _addressId;
    map['status'] = _status;
    map['isDeleted'] = _isDeleted;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['rejectionReason'] = _rejectionReason;
    map['reviewedAt'] = _reviewedAt;
    map['reviewedBy'] = _reviewedBy;
    return map;
  }
}
