class ReviewModel {
  ReviewModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  ReviewModel.fromJson(dynamic json) {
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
  Data({List<ReviewData>? reviews, Pagination? pagination}) {
    _reviews = reviews;
    _pagination = pagination;
  }

  Data.fromJson(dynamic json) {
    if (json['reviews'] != null) {
      _reviews = [];
      json['reviews'].forEach((v) {
        _reviews?.add(ReviewData.fromJson(v));
      });
    }
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  List<ReviewData>? _reviews;
  Pagination? _pagination;

  List<ReviewData>? get reviews => _reviews;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_reviews != null) {
      map['reviews'] = _reviews?.map((v) => v.toJson()).toList();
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

class ReviewData {
  ReviewData({String? id, UserId? userId, num? rating, String? createdAt, String? comment, String? imageUrls}) {
    _id = id;
    _userId = userId;
    _rating = rating;
    _createdAt = createdAt;
    _comment = comment;
    _imageUrls = imageUrls;
  }

  ReviewData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    _rating = json['rating'];
    _createdAt = json['createdAt'];
    _comment = json['comment'];
    _imageUrls = json['imageUrls'];
  }
  String? _id;
  UserId? _userId;
  num? _rating;
  String? _createdAt;
  String? _comment;
  String? _imageUrls;

  String? get id => _id;
  UserId? get userId => _userId;
  num? get rating => _rating;
  String? get createdAt => _createdAt;
  String? get comment => _comment;
  String? get imageUrls => _imageUrls;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    if (_userId != null) {
      map['userId'] = _userId?.toJson();
    }
    map['rating'] = _rating;
    map['createdAt'] = _createdAt;
    map['comment'] = _comment;
    map['imageUrls'] = _imageUrls;
    return map;
  }
}

class UserId {
  UserId({String? id, String? name, String? profilePicture}) {
    _id = id;
    _name = name;
    _profilePicture = profilePicture;
  }

  UserId.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _profilePicture = json['profilePicture'];
  }
  String? _id;
  String? _name;
  String? _profilePicture;

  String? get id => _id;
  String? get name => _name;
  String? get profilePicture => _profilePicture;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['profilePicture'] = _profilePicture;
    return map;
  }
}
