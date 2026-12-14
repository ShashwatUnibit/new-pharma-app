class FaqModel {
  FaqModel({String? status, String? message, List<Faq>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  FaqModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Faq.fromJson(v));
      });
    }
  }
  String? _status;
  String? _message;
  List<Faq>? _data;

  String? get status => _status;
  String? get message => _message;
  List<Faq>? get data => _data;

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

class Faq {
  Faq({String? id, String? title, String? category, String? description, bool? isDeleted, String? createdAt, String? updatedAt}) {
    _id = id;
    _title = title;
    _category = category;
    _description = description;
    _isDeleted = isDeleted;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  Faq.fromJson(dynamic json) {
    _id = json['_id'];
    _title = json['title'];
    _category = json['category'];
    _description = json['description'];
    _isDeleted = json['isDeleted'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  String? _id;
  String? _title;
  String? _category;
  String? _description;
  bool? _isDeleted;
  String? _createdAt;
  String? _updatedAt;

  String? get id => _id;
  String? get title => _title;
  String? get category => _category;
  String? get description => _description;
  bool? get isDeleted => _isDeleted;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['title'] = _title;
    map['category'] = _category;
    map['description'] = _description;
    map['isDeleted'] = _isDeleted;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}
