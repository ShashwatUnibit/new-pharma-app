import 'package:drHeals/data/models/product.model.dart';

class WishModel {
  WishModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  WishModel.fromJson(dynamic json) {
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
  Data({List<WishData>? wishlistItems, Pagination? pagination}) {
    _wishlistItems = wishlistItems;
    _pagination = pagination;
  }

  Data.fromJson(dynamic json) {
    if (json['wishlistItems'] != null) {
      _wishlistItems = [];
      json['wishlistItems'].forEach((v) {
        _wishlistItems?.add(WishData.fromJson(v));
      });
    }
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  List<WishData>? _wishlistItems;
  Pagination? _pagination;

  List<WishData>? get wishlistItems => _wishlistItems;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_wishlistItems != null) {
      map['wishlistItems'] = _wishlistItems?.map((v) => v.toJson()).toList();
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

class WishData {
  WishData({
    String? id,
    String? userId,
    ProductData? productId,
    String? variantId,
    String? hashId,
    bool? isRemoved,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _userId = userId;
    _productId = productId;
    _variantId = variantId;
    _hashId = hashId;
    _isRemoved = isRemoved;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  WishData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _productId = json['productId'] != null ? ProductData.fromJson(json['productId']) : null;
    _variantId = json['variantId'];
    _hashId = json['hashId'];
    _isRemoved = json['isRemoved'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  String? _id;
  String? _userId;
  ProductData? _productId;
  String? _variantId;
  String? _hashId;
  bool? _isRemoved;
  String? _createdAt;
  String? _updatedAt;

  String? get id => _id;
  String? get userId => _userId;
  ProductData? get productId => _productId;
  String? get variantId => _variantId;
  String? get hashId => _hashId;
  bool? get isRemoved => _isRemoved;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    if (_productId != null) {
      map['productId'] = _productId?.toJson();
    }
    map['variantId'] = _variantId;
    map['hashId'] = _hashId;
    map['isRemoved'] = _isRemoved;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}
