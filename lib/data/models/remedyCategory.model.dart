class RemedyCategoryModel {
  RemedyCategoryModel({String? status, String? message, List<RemedyCategoryData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  RemedyCategoryModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(RemedyCategoryData.fromJson(v));
      });
    }
  }

  String? _status;
  String? _message;
  List<RemedyCategoryData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<RemedyCategoryData>? get data => _data;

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

class RemedyCategoryData {
  RemedyCategoryData({String? id, String? name, String? description, String? imageUrl, num? order}) {
    _id = id;
    _name = name;
    _description = description;
    _imageUrl = imageUrl;
    _order = order;
  }

  RemedyCategoryData.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _description = json['description'];
    _imageUrl = json['imageUrl'];
    _order = json['order'];
  }

  String? _id;
  String? _name;
  String? _description;
  String? _imageUrl;
  num? _order;

  String? get id => _id;
  String? get name => _name;
  String? get description => _description;
  String? get imageUrl => _imageUrl;
  num? get order => _order;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['description'] = _description;
    map['imageUrl'] = _imageUrl;
    map['order'] = _order;
    return map;
  }
}
