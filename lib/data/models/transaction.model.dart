class TransactionModel {
  TransactionModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  TransactionModel.fromJson(dynamic json) {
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
  Data({List<TransactionData>? transactions, Pagination? pagination}) {
    _transactions = transactions;
    _pagination = pagination;
  }

  Data.fromJson(dynamic json) {
    if (json['transactions'] != null) {
      _transactions = [];
      json['transactions'].forEach((v) {
        _transactions?.add(TransactionData.fromJson(v));
      });
    }
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  List<TransactionData>? _transactions;
  Pagination? _pagination;

  List<TransactionData>? get transactions => _transactions;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_transactions != null) {
      map['transactions'] = _transactions?.map((v) => v.toJson()).toList();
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

class TransactionData {
  TransactionData({
    String? id,
    String? userId,
    num? amount,
    String? txType,
    String? txMode,
    String? actionByAdminId,
    String? description,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _userId = userId;
    _amount = amount;
    _txType = txType;
    _txMode = txMode;
    _actionByAdminId = actionByAdminId;
    _description = description;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  TransactionData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _amount = json['amount'];
    _txType = json['txType'];
    _txMode = json['txMode'];
    _actionByAdminId = json['actionByAdminId'];
    _description = json['description'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  String? _id;
  String? _userId;
  num? _amount;
  String? _txType;
  String? _txMode;
  String? _actionByAdminId;
  String? _description;
  String? _createdAt;
  String? _updatedAt;

  String? get id => _id;
  String? get userId => _userId;
  num? get amount => _amount;
  String? get txType => _txType;
  String? get txMode => _txMode;
  String? get actionByAdminId => _actionByAdminId;
  String? get description => _description;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['amount'] = _amount;
    map['txType'] = _txType;
    map['txMode'] = _txMode;
    map['actionByAdminId'] = _actionByAdminId;
    map['description'] = _description;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}
