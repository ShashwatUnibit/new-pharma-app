class StripModel {
  String? status;
  String? message;
  List<StripData>? data;

  StripModel({this.status, this.message, this.data});

  StripModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <StripData>[];
      json['data'].forEach((v) {
        data!.add(new StripData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StripData {
  String? sId;
  String? title;
  String? redirect;
  String? description;
  String? ctaText;
  bool? status;
  int? orderData;
  List<String>? bannerTag;
  String? redirectValue;
  String? bannersType;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  String? imageUrl;

  StripData(
      {this.sId,
        this.title,
        this.redirect,
        this.description,
        this.ctaText,
        this.status,
        this.orderData,
        this.bannerTag,
        this.redirectValue,
        this.bannersType,
        this.isDeleted,
        this.createdAt,
        this.updatedAt,
        this.imageUrl});

  StripData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    redirect = json['redirect'];
    description = json['description'];
    ctaText = json['ctaText'];
    status = json['status'];
    orderData = json['orderData'];
    if (json['bannerTag'] != null) {
      bannerTag = json['bannerTag'].cast<String>();
    }
    redirectValue = json['redirectValue'];
    bannersType = json['bannersType'];
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    imageUrl = json['imageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['redirect'] = this.redirect;
    data['description'] = this.description;
    data['ctaText'] = this.ctaText;
    data['status'] = this.status;
    data['orderData'] = this.orderData;
    if (this.bannerTag != null) {
      data['bannerTag'] = this.bannerTag;
    }
    data['redirectValue'] = this.redirectValue;
    data['bannersType'] = this.bannersType;
    data['isDeleted'] = this.isDeleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['imageUrl'] = this.imageUrl;
    return data;
  }
}
