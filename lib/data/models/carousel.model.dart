class CarouselModel {
  CarouselModel({String? status, String? message, List<CarouselData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  CarouselModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CarouselData.fromJson(v));
      });
    }
  }
  String? _status;
  String? _message;
  List<CarouselData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<CarouselData>? get data => _data;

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

class CarouselData {
  String? sId;
  String? title;
  String? imageUrl;
  String? redirect;
  bool? status;
  num? orderData;
  List<String>? bannerTag;
  String? redirectValue;
  String? bannersType;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;

  CarouselData({this.sId, this.title, this.imageUrl, this.redirect, this.status, this.orderData, this.bannerTag, this.redirectValue, this.bannersType, this.isDeleted, this.createdAt, this.updatedAt});

  CarouselData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    imageUrl = json['imageUrl'];
    redirect = json['redirect'];
    status = json['status'];
    orderData = json['orderData'];
    bannerTag = json['bannerTag'].cast<String>();
    redirectValue = json['redirectValue'];
    bannersType = json['bannersType'];
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['imageUrl'] = this.imageUrl;
    data['redirect'] = this.redirect;
    data['status'] = this.status;
    data['orderData'] = this.orderData;
    data['bannerTag'] = this.bannerTag;
    data['redirectValue'] = this.redirectValue;
    data['bannersType'] = this.bannersType;
    data['isDeleted'] = this.isDeleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
