import 'package:drHeals/data/models/appSetting.model.dart';

class RemedyModel {
  RemedyModel({String? status, String? message, List<RemedyData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  RemedyModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(RemedyData.fromJson(v));
      });
    }
  }

  String? _status;
  String? _message;
  List<RemedyData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<RemedyData>? get data => _data;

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

class RemedyData {
  RemedyData({
    String? id,
    String? title,
    List<String>? tags,
    String? description,
    List<String>? images,
    num? basePrice,
    num? discountPrice,
    List<Faq>? faq,
  }) {
    _id = id;
    _title = title;
    _tags = tags;
    _description = description;
    _images = images;
    _basePrice = basePrice;
    _discountPrice = discountPrice;
    _faq = faq;
  }

  RemedyData.fromJson(dynamic json) {
    _id = json['_id'];
    _title = json['title'];
    _tags = json['tags'] != null ? List<String>.from(json['tags']) : null;
    _description = json['description'];
    _images = json['images'] != null ? List<String>.from(json['images']) : null;
    _basePrice = json['basePrice'];
    _discountPrice = json['discountPrice'];
    if (json['faq'] != null) {
      _faq = [];
      json['faq'].forEach((v) {
        _faq?.add(Faq.fromJson(v));
      });
    }
  }

  String? _id;
  String? _title;
  List<String>? _tags;
  String? _description;
  List<String>? _images;
  num? _basePrice;
  num? _discountPrice;
  List<Faq>? _faq;

  String? get id => _id;
  String? get title => _title;
  List<String>? get tags => _tags;
  String? get description => _description;
  List<String>? get images => _images;
  num? get basePrice => _basePrice;
  num? get discountPrice => _discountPrice;
  List<Faq>? get faq => _faq;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['title'] = _title;
    map['tags'] = _tags;
    map['description'] = _description;
    map['images'] = _images;
    map['basePrice'] = _basePrice;
    map['discountPrice'] = _discountPrice;
    if (_faq != null) {
      map['faq'] = _faq?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
