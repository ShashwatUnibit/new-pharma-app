class MyReviewModel {
  MyReviewModel({String? status, String? message, MyReviewData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  MyReviewModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? MyReviewData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  MyReviewData? _data;

  String? get status => _status;
  String? get message => _message;
  MyReviewData? get data => _data;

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

class MyReviewData {
  MyReviewData({
    String? id,
    String? userId,
    String? productId,
    String? orderId,
    String? hashId,
    num? rating,
    String? createdAt,
    String? updatedAt,
    String? comment,
    String? imageUrls,
  }) {
    _id = id;
    _userId = userId;
    _productId = productId;
    _orderId = orderId;
    _hashId = hashId;
    _rating = rating;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _comment = comment;
    _imageUrls = imageUrls;
  }

  MyReviewData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _productId = json['productId'];
    _orderId = json['orderId'];
    _hashId = json['hashId'];
    _rating = json['rating'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _comment = json['comment'];
    _imageUrls = json['imageUrls'];
  }
  String? _id;
  String? _userId;
  String? _productId;
  String? _orderId;
  String? _hashId;
  num? _rating;
  String? _createdAt;
  String? _updatedAt;
  String? _comment;
  String? _imageUrls;

  String? get id => _id;
  String? get userId => _userId;
  String? get productId => _productId;
  String? get orderId => _orderId;
  String? get hashId => _hashId;
  num? get rating => _rating;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get comment => _comment;
  String? get imageUrls => _imageUrls;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['productId'] = _productId;
    map['orderId'] = _orderId;
    map['hashId'] = _hashId;
    map['rating'] = _rating;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['comment'] = _comment;
    map['imageUrls'] = _imageUrls;
    return map;
  }
}
