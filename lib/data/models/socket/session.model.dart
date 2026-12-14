class SessionResponseModel {
  SessionResponseModel({String? status, String? message, SessionData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  SessionResponseModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? SessionData.fromJson(json['data']) : null;
  }

  String? _status;
  String? _message;
  SessionData? _data;

  String? get status => _status;
  String? get message => _message;
  SessionData? get data => _data;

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

class SessionData {
  SessionData({
    String? sessionId,
    String? status,
    WalletBreakdown? wallet,
    num? minutes,
    num? totalBilledAmount,
    AstrologerDetails? astrologerDetails,
    String? endReason,
  }) {
    _sessionId = sessionId;
    _status = status;
    _wallet = wallet;
    _minutes = minutes;
    _totalBilledAmount = totalBilledAmount;
    _astrologerDetails = astrologerDetails;
    _endReason = endReason;
  }

  SessionData.fromJson(dynamic json) {
    _sessionId = json['sessionId'];
    _status = json['status'];
    _wallet = json['wallet'] != null ? WalletBreakdown.fromJson(json['wallet']) : null;
    _minutes = json['minutes'];
    _totalBilledAmount = json['totalBilledAmount'];
    _astrologerDetails = json['astrologerDetails'] != null ? AstrologerDetails.fromJson(json['astrologerDetails']) : null;
    _endReason = json['endReason'];
  }

  String? _sessionId;
  String? _status;
  WalletBreakdown? _wallet;
  num? _minutes;
  num? _totalBilledAmount;
  AstrologerDetails? _astrologerDetails;
  String? _endReason;

  String? get sessionId => _sessionId;
  String? get status => _status;
  WalletBreakdown? get wallet => _wallet;
  num? get minutes => _minutes;
  num? get totalBilledAmount => _totalBilledAmount;
  AstrologerDetails? get astrologerDetails => _astrologerDetails;
  String? get endReason => _endReason;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sessionId'] = _sessionId;
    map['status'] = _status;
    if (_wallet != null) {
      map['wallet'] = _wallet!.toJson();
    }
    map['minutes'] = _minutes;
    map['totalBilledAmount'] = _totalBilledAmount;
    if (_astrologerDetails != null) {
      map['astrologerDetails'] = _astrologerDetails!.toJson();
    }
    map['endReason'] = _endReason;
    return map;
  }
}

class WalletBreakdown {
  WalletBreakdown({num? user, num? astrologer}) {
    _user = user;
    _astrologer = astrologer;
  }

  WalletBreakdown.fromJson(dynamic json) {
    _user = json['user'];
    _astrologer = json['astrologer'];
  }

  num? _user;
  num? _astrologer;

  num? get user => _user;
  num? get astrologer => _astrologer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['user'] = _user;
    map['astrologer'] = _astrologer;
    return map;
  }
}

class AstrologerDetails {
  AstrologerDetails({String? id, String? username, String? profilePicture, num? pricePerMinute, bool? isAiAstrologer}) {
    _id = id;
    _username = username;
    _profilePicture = profilePicture;
    _pricePerMinute = pricePerMinute;
    _isAiAstrologer = isAiAstrologer;
  }

  AstrologerDetails.fromJson(dynamic json) {
    _id = json['_id'];
    _username = json['username'];
    _profilePicture = json['profilePicture'];
    _pricePerMinute = json['pricePerMinute'];
    _isAiAstrologer = json['isAiAstrologer'];
  }

  String? _id;
  String? _username;
  String? _profilePicture;
  num? _pricePerMinute;
  bool? _isAiAstrologer;

  String? get id => _id;
  String? get username => _username;
  String? get profilePicture => _profilePicture;
  num? get pricePerMinute => _pricePerMinute;
  bool? get isAiAstrologer => _isAiAstrologer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['username'] = _username;
    map['profilePicture'] = _profilePicture;
    map['pricePerMinute'] = _pricePerMinute;
    map['isAiAstrologer'] = _isAiAstrologer;
    return map;
  }
}
