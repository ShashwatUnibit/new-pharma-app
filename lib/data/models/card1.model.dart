import 'package:drHeals/data/models/product.model.dart';

class Card1Model {
  Card1Model({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  Card1Model.fromJson(dynamic json) {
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
  Data({String? type, List<ProductData>? products}) {
    _type = type;
    _products = products;
  }

  Data.fromJson(dynamic json) {
    _type = json['type'];
    if (json['products'] != null) {
      _products = [];
      json['products'].forEach((v) {
        _products?.add(ProductData.fromJson(v));
      });
    }
  }
  String? _type;
  List<ProductData>? _products;

  String? get type => _type;
  List<ProductData>? get products => _products;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = _type;
    if (_products != null) {
      map['products'] = _products?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
