import 'package:drHeals/data/models/product.model.dart';

class CartModel {
  CartModel({String? status, String? message, List<CartData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  CartModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CartData.fromJson(v));
      });
    }
  }
  String? _status;
  String? _message;
  List<CartData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<CartData>? get data => _data;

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

class CartData {
  CartData({
    String? id,
    String? userId,
    ProductData? productId,
    String? hashId,
    num? quantity,
    String? variantId,
    bool? isRemoved,
    String? createdAt,
    String? updatedAt,
    CoverDetails? coverDetails,
  }) {
    _id = id;
    _userId = userId;
    _productId = productId;
    _hashId = hashId;
    _quantity = quantity;
    _variantId = variantId;
    _isRemoved = isRemoved;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _coverDetails = coverDetails;
  }

  CartData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _productId = json['productId'] != null ? ProductData.fromJson(json['productId']) : null;
    _hashId = json['hashId'];
    _quantity = json['quantity'];
    _variantId = json['variantId'];
    _isRemoved = json['isRemoved'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _coverDetails = json['coverDetails'] != null ? CoverDetails.fromJson(json['coverDetails']) : null;
  }
  String? _id;
  String? _userId;
  ProductData? _productId;
  String? _hashId;
  num? _quantity;
  String? _variantId;
  bool? _isRemoved;
  String? _createdAt;
  String? _updatedAt;
  CoverDetails? _coverDetails;

  String? get id => _id;
  String? get userId => _userId;
  ProductData? get productId => _productId;
  String? get hashId => _hashId;
  num? get quantity => _quantity;
  String? get variantId => _variantId;
  bool? get isRemoved => _isRemoved;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  CoverDetails? get coverDetails => _coverDetails;

  set setQuantity(num qty) => _quantity = qty;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    if (_productId != null) {
      map['productId'] = _productId?.toJson();
    }
    map['hashId'] = _hashId;
    map['quantity'] = _quantity;
    map['variantId'] = _variantId;
    map['isRemoved'] = _isRemoved;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    if (_coverDetails != null) {
      map['coverDetails'] = _coverDetails?.toJson();
    }
    return map;
  }
}

class CoverDetails {
  CoverDetails({String? mobileName, String? mobileBrand, String? coverType, String? customizeCoverImage, num? basePrice, num? price}) {
    _mobileName = mobileName;
    _mobileBrand = mobileBrand;
    _coverType = coverType;
    _customizeCoverImage = customizeCoverImage;
    _basePrice = basePrice;
    _price = price;
  }

  CoverDetails.fromJson(dynamic json) {
    _mobileName = json['mobileName'];
    _mobileBrand = json['mobileBrand'];
    _coverType = json['coverType'];
    _customizeCoverImage = json['customizeCoverImage'];
    _basePrice = json['basePrice'];
    _price = json['price'];
  }

  String? _mobileName;
  String? _mobileBrand;
  String? _coverType;
  String? _customizeCoverImage;
  num? _basePrice;
  num? _price;

  String? get mobileName => _mobileName;
  String? get mobileBrand => _mobileBrand;
  String? get coverType => _coverType;
  String? get customizeCoverImage => _customizeCoverImage;
  num? get basePrice => _basePrice;
  num? get price => _price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['mobileName'] = _mobileName;
    map['mobileBrand'] = _mobileBrand;
    map['coverType'] = _coverType;
    map['customizeCoverImage'] = _customizeCoverImage;
    map['basePrice'] = _basePrice;
    map['price'] = _price;
    return map;
  }
}
