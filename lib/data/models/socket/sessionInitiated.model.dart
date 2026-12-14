class SessionInitiatedResponse {
  SessionInitiatedResponse({String? status, String? message, SessionInitiatedData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  SessionInitiatedResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? SessionInitiatedData.fromJson(json['data']) : null;
  }

  String? _status;
  String? _message;
  SessionInitiatedData? _data;

  String? get status => _status;
  String? get message => _message;
  SessionInitiatedData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data!.toJson();
    }
    return map;
  }
}

class SessionInitiatedData {
  SessionInitiatedData({
    String? userId,
    String? astrologerId,
    String? chatProfileId,
    String? status,
    num? pricePerMinute,
    num? astrologerUnreadCount,
    num? userUnreadCount,
    String? startedAt,
    bool? isDeleted,
    bool? isActive,
    String? id,
    String? createdAt,
    String? updatedAt,
  }) {
    _userId = userId;
    _astrologerId = astrologerId;
    _chatProfileId = chatProfileId;
    _status = status;
    _pricePerMinute = pricePerMinute;
    _astrologerUnreadCount = astrologerUnreadCount;
    _userUnreadCount = userUnreadCount;
    _startedAt = startedAt;
    _isDeleted = isDeleted;
    _isActive = isActive;
    _id = id;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  SessionInitiatedData.fromJson(dynamic json) {
    _userId = json['userId'];
    _astrologerId = json['astrologerId'];
    _chatProfileId = json['chatProfileId'];
    _status = json['status'];
    _pricePerMinute = json['pricePerMinute'];
    _astrologerUnreadCount = json['astrologerUnreadCount'];
    _userUnreadCount = json['userUnreadCount'];
    _startedAt = json['startedAt'];
    _isDeleted = json['isDeleted'];
    _isActive = json['isActive'];
    _id = json['_id'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }

  String? _userId;
  String? _astrologerId;
  String? _chatProfileId;
  String? _status;
  num? _pricePerMinute;
  num? _astrologerUnreadCount;
  num? _userUnreadCount;
  String? _startedAt;
  bool? _isDeleted;
  bool? _isActive;
  String? _id;
  String? _createdAt;
  String? _updatedAt;

  String? get userId => _userId;
  String? get astrologerId => _astrologerId;
  String? get chatProfileId => _chatProfileId;
  String? get status => _status;
  num? get pricePerMinute => _pricePerMinute;
  num? get astrologerUnreadCount => _astrologerUnreadCount;
  num? get userUnreadCount => _userUnreadCount;
  String? get startedAt => _startedAt;
  bool? get isDeleted => _isDeleted;
  bool? get isActive => _isActive;
  String? get id => _id;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = _userId;
    map['astrologerId'] = _astrologerId;
    map['chatProfileId'] = _chatProfileId;
    map['status'] = _status;
    map['pricePerMinute'] = _pricePerMinute;
    map['astrologerUnreadCount'] = _astrologerUnreadCount;
    map['userUnreadCount'] = _userUnreadCount;
    map['startedAt'] = _startedAt;
    map['isDeleted'] = _isDeleted;
    map['isActive'] = _isActive;
    map['_id'] = _id;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}
