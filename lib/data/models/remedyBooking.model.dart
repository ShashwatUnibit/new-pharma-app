class RemedyBookingModel {
  RemedyBookingModel({String? status, String? message, List<RemedyBookingData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  RemedyBookingModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(RemedyBookingData.fromJson(v));
      });
    }
  }

  String? _status;
  String? _message;
  List<RemedyBookingData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<RemedyBookingData>? get data => _data;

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

class RemedyBookingData {
  RemedyBookingData({
    String? id,
    RemedyId? remedyId,
    num? pricePaid,
    String? paymentRef,
    String? status,
    String? bookedAt,
    List<String>? proofFiles,
    num? rating,
    String? review,
  }) {
    _id = id;
    _remedyId = remedyId;
    _pricePaid = pricePaid;
    _paymentRef = paymentRef;
    _status = status;
    _bookedAt = bookedAt;
    _proofFiles = proofFiles;
    _rating = rating;
    _review = review;
  }

  RemedyBookingData.fromJson(dynamic json) {
    _id = json['_id'];
    _remedyId = json['remedyId'] != null ? RemedyId.fromJson(json['remedyId']) : null;
    _pricePaid = json['pricePaid'];
    _paymentRef = json['paymentRef'];
    _status = json['status'];
    _bookedAt = json['bookedAt'];
    _proofFiles = json['proofFiles'] != null ? List<String>.from(json['proofFiles']) : null;
    _rating = json['rating'];
    _review = json['review'];
  }

  String? _id;
  RemedyId? _remedyId;
  num? _pricePaid;
  String? _paymentRef;
  String? _status;
  String? _bookedAt;
  List<String>? _proofFiles;
  num? _rating;
  String? _review;

  String? get id => _id;
  RemedyId? get remedyId => _remedyId;
  num? get pricePaid => _pricePaid;
  String? get paymentRef => _paymentRef;
  String? get status => _status;
  String? get bookedAt => _bookedAt;
  List<String>? get proofFiles => _proofFiles;
  num? get rating => _rating;
  String? get review => _review;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    if (_remedyId != null) {
      map['remedyId'] = _remedyId?.toJson();
    }
    map['pricePaid'] = _pricePaid;
    map['paymentRef'] = _paymentRef;
    map['status'] = _status;
    map['bookedAt'] = _bookedAt;
    map['proofFiles'] = _proofFiles;
    map['rating'] = _rating;
    map['review'] = _review;
    return map;
  }
}

class RemedyId {
  RemedyId({String? id, String? title, String? description, num? basePrice, List<String>? images}) {
    _id = id;
    _title = title;
    _description = description;
    _basePrice = basePrice;
    _images = images;
  }

  RemedyId.fromJson(dynamic json) {
    _id = json['_id'];
    _title = json['title'];
    _description = json['description'];
    _basePrice = json['basePrice'];
    _images = json['images'] != null ? List<String>.from(json['images']) : null;
  }

  String? _id;
  String? _title;
  String? _description;
  num? _basePrice;
  List<String>? _images;

  String? get id => _id;
  String? get title => _title;
  String? get description => _description;
  num? get basePrice => _basePrice;
  List<String>? get images => _images;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['title'] = _title;
    map['description'] = _description;
    map['basePrice'] = _basePrice;
    map['images'] = _images;
    return map;
  }
}
