class CategoryModel {
  CategoryModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  CategoryModel.fromJson(dynamic json) {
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
  Data({List<Categories>? categories, List<CategoryGroups>? categoryGroups}) {
    _categories = categories;
    _categoryGroups = categoryGroups;
  }

  Data.fromJson(dynamic json) {
    if (json['categories'] != null) {
      _categories = [];
      json['categories'].forEach((v) {
        _categories?.add(Categories.fromJson(v));
      });
    }
    if (json['categoryGroups'] != null) {
      _categoryGroups = [];
      json['categoryGroups'].forEach((v) {
        _categoryGroups?.add(CategoryGroups.fromJson(v));
      });
    }
  }
  List<Categories>? _categories;
  List<CategoryGroups>? _categoryGroups;

  List<Categories>? get categories => _categories;
  List<CategoryGroups>? get categoryGroups => _categoryGroups;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_categories != null) {
      map['categories'] = _categories?.map((v) => v.toJson()).toList();
    }
    if (_categoryGroups != null) {
      map['categoryGroups'] = _categoryGroups?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class CategoryGroups extends BaseCategoryItem {
  CategoryGroups({String? id, String? name, String? description, String? icon, String? largeIcon, num? order, List<Categories>? categories, num? productCount}) {
    _id = id;
    _name = name;
    _description = description;
    _icon = icon;
    _largeIcon = largeIcon;
    _order = order;
    _categories = categories;
    _productCount = productCount;
  }

  CategoryGroups.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _description = json['description'];
    _icon = json['icon'];
    _largeIcon = json['largeIcon'];
    _order = json['order'];
    _productCount = json['productCount'];
    if (json['categories'] != null) {
      _categories = [];
      json['categories'].forEach((v) {
        _categories?.add(Categories.fromJson(v));
      });
    }
  }
  String? _id;
  String? _name;
  String? _description;
  String? _icon;
  num? _productCount;
  String? _largeIcon;
  num? _order;
  List<Categories>? _categories;

  @override
  String? get id => _id;
  @override
  String? get name => _name;
  @override
  String? get description => _description;
  @override
  String? get icon => _icon;
  String? get largeIcon => _largeIcon;
  num? get order => _order;
  num? get productCount => _productCount;
  List<Categories>? get categories => _categories;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['description'] = _description;
    map['icon'] = _icon;
    map['largeIcon'] = _largeIcon;
    map['order'] = _order;
    map['productCount'] = _productCount;
    if (_categories != null) {
      map['categories'] = _categories?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Categories extends BaseCategoryItem {
  Categories({
    String? id,
    String? name,
    String? description,
    bool? isActive,
    bool? isDeleted,
    String? icon,
    String? largeIcon,
    num? productCount,
    num? order,
    List<String>? tags,
    String? createdAt,
    String? updatedAt,
    String? imageUrl,
  }) {
    _id = id;
    _name = name;
    _description = description;
    _isActive = isActive;
    _isDeleted = isDeleted;
    _icon = icon;
    _largeIcon = largeIcon;
    _order = order;
    _productCount = productCount;
    _tags = tags;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  Categories.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _description = json['description'];
    _isActive = json['isActive'];
    _isDeleted = json['isDeleted'];
    _icon = json['icon'];
    _largeIcon = json['largeIcon'];
    _order = json['order'];
    _productCount = json['productCount'];
    _tags = json['tags'] != null ? json['tags'].cast<String>() : [];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  String? _id;
  String? _name;
  String? _description;
  bool? _isActive;
  bool? _isDeleted;
  String? _icon;
  String? _largeIcon;
  num? _order;
  num? _productCount;
  List<String>? _tags;
  String? _createdAt;
  String? _updatedAt;

  @override
  String? get id => _id;
  @override
  String? get name => _name;
  @override
  String? get description => _description;
  bool? get isActive => _isActive;
  bool? get isDeleted => _isDeleted;
  @override
  String? get icon => _icon;
  String? get largeIcon => _largeIcon;
  num? get order => _order;
  num? get productCount => _productCount;
  List<String>? get tags => _tags;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['description'] = _description;
    map['isActive'] = _isActive;
    map['isDeleted'] = _isDeleted;
    map['icon'] = _icon;
    map['largeIcon'] = _largeIcon;
    map['order'] = _order;
    map['productCount'] = _productCount;
    map['tags'] = _tags;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}

abstract class BaseCategoryItem {
  String? get id;
  String? get name;
  String? get description;
  String? get icon;
  num? get productCount;
}
