class CouponModel {
  String? status;
  String? message;
  List<CouponData>? data;

  CouponModel({this.status, this.message, this.data});

  CouponModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    final list = json['data'] ?? json['couponData'];
    if (list != null) {
      data = <CouponData>[];
      list.forEach((v) {
        data!.add(CouponData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['couponData'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CouponData {
  String? sId;
  String? code;
  String? discountType;
  num? discountValue;
  num? minPurchaseAmount;
  num? totalUsedCount;
  num? maxDiscountAmount;
  String? startDate;
  String? expiryDate;
  bool? isActive;
  bool? isDeleted;
  bool? isCashbackCoupon;
  String? createdBy;
  String? vendorGroupId;
  String? createdAt;
  String? updatedAt;
  num? iV;

  CouponData({
    this.sId,
    this.code,
    this.discountType,
    this.discountValue,
    this.minPurchaseAmount,
    this.totalUsedCount,
    this.maxDiscountAmount,
    this.isCashbackCoupon,
    this.startDate,
    this.expiryDate,
    this.isActive,
    this.isDeleted,
    this.createdBy,
    this.vendorGroupId,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  CouponData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    code = json['code'];
    discountType = json['discountType'];
    discountValue = _parseNum(json['discountValue']);
    minPurchaseAmount = _parseNum(json['minPurchaseAmount']);
    totalUsedCount = _parseNum(json['totalUsedCount']);
    maxDiscountAmount = _parseNum(json['maxDiscountAmount']);
    isCashbackCoupon = json['isCashbackCoupon'];
    startDate = json['startDate'];
    expiryDate = json['expiryDate'];
    isActive = json['isActive'];
    isDeleted = json['isDeleted'];
    createdBy = json['createdBy'];
    vendorGroupId = json['vendorGroupId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = _parseNum(json['__v']);
  }

  static num? _parseNum(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    if (value is String) return num.tryParse(value);
    return null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['code'] = this.code;
    data['discountType'] = this.discountType;
    data['discountValue'] = this.discountValue;
    data['minPurchaseAmount'] = this.minPurchaseAmount;
    data['maxDiscountAmount'] = this.maxDiscountAmount;
    data['isCashbackCoupon'] = this.isCashbackCoupon;
    data['totalUsedCount'] = this.totalUsedCount;
    data['startDate'] = this.startDate;
    data['expiryDate'] = this.expiryDate;
    data['isActive'] = this.isActive;
    data['isDeleted'] = this.isDeleted;
    data['createdBy'] = this.createdBy;
    data['vendorGroupId'] = this.vendorGroupId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}
