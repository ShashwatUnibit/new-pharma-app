import 'package:drHeals/data/models/product.model.dart';
import 'address.model.dart';
import 'myReview.model.dart';

class OrderDetailsModel {
  OrderDetailsModel({String? status, String? message, OrderDetailsData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  OrderDetailsModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? OrderDetailsData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  OrderDetailsData? _data;

  String? get status => _status;
  String? get message => _message;
  OrderDetailsData? get data => _data;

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

class OrderDetailsData {
  OrderDetailsData({
    String? id,
    String? userId,
    String? OID,
    List<Products>? products,
    bool? isPrescriptionRequired,
    bool? hasPrescription,
    List<dynamic>? prescriptionLink,
    String? orderFor,
    String? patientName,
    List<String>? cartIds,
    String? couponId,
    PaymentSummary? paymentSummary,
    String? paymentMethod,
    String? paymentId,
    AddressData? address,
    String? paymentStatus,
    bool? isAvailableForRepayment,
    bool? isAvailableForCancellation,
    String? orderStatus,
    bool? isAvailableForReturn,
    String? createdAt,
    String? updatedAt,
    String? cancelStatus,
    String? returnStatus,
    ShipmentDetails? shipmentDetails,
  }) {
    _id = id;
    _userId = userId;
    _products = products;
    _OID = OID;
    _cartIds = cartIds;
    _couponId = couponId;
    _isPrescriptionRequired = isPrescriptionRequired;
    _hasPrescription = hasPrescription;
    _prescriptionLink = prescriptionLink;
    _orderFor = orderFor;
    _patientName = patientName;
    _paymentId = paymentId;
    _paymentSummary = paymentSummary;
    _paymentMethod = paymentMethod;
    _address = address;
    _paymentStatus = paymentStatus;
    _isAvailableForRepayment = isAvailableForRepayment;
    _isAvailableForCancellation = isAvailableForCancellation;
    _orderStatus = orderStatus;
    _isAvailableForReturn = isAvailableForReturn;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _cancelStatus = cancelStatus;
    _returnStatus = returnStatus;
    _shipmentDetails = shipmentDetails;
  }

  OrderDetailsData.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _OID = json['OID'];
    if (json['products'] != null) {
      _products = [];
      json['products'].forEach((v) {
        _products?.add(Products.fromJson(v));
      });
    }
    _cartIds = json['cartIds'] != null ? json['cartIds'].cast<String>() : [];
    _couponId = json['couponId'];
    _isPrescriptionRequired = json['isPrescriptionRequired'];
    _hasPrescription = json['hasPrescription'];
    if (json['prescriptionLink'] != null) {
      _prescriptionLink = List<String>.from(json['prescriptionLink']);
    }
    _orderFor = json['orderFor'];
    _patientName = json['patientName'];
    _paymentId = json['paymentId'];
    _paymentSummary = json['paymentSummary'] != null ? PaymentSummary.fromJson(json['paymentSummary']) : null;
    _paymentMethod = json['paymentMethod'];
    _address = json['address'] != null ? AddressData.fromJson(json['address']) : null;
    _paymentStatus = json['paymentStatus'];
    _isAvailableForRepayment = json['isAvailableForRepayment'];
    _isAvailableForCancellation = json['isAvailableForCancellation'];
    _orderStatus = json['orderStatus'];
    _isAvailableForReturn = json['isAvailableForReturn'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _cancelStatus = json['cancelStatus'];
    _returnStatus = json['returnStatus'];
    _shipmentDetails = json['shipmentDetails'] != null ? ShipmentDetails.fromJson(json['shipmentDetails']) : null;
  }
  String? _id;
  String? _userId;
  String? _OID;
  List<Products>? _products;
  List<String>? _cartIds;
  String? _couponId;
  bool? _isPrescriptionRequired;
  bool? _hasPrescription;
  List<dynamic>? _prescriptionLink;
  String? _orderFor;
  String? _patientName;
  String? _paymentId;
  PaymentSummary? _paymentSummary;
  String? _paymentMethod;
  AddressData? _address;
  String? _paymentStatus;
  bool? _isAvailableForRepayment;
  bool? _isAvailableForCancellation;
  String? _orderStatus;
  bool? _isAvailableForReturn;
  String? _createdAt;
  String? _updatedAt;
  String? _cancelStatus;
  String? _returnStatus;
  ShipmentDetails? _shipmentDetails;

  String? get id => _id;
  String? get userId => _userId;
  String? get OID => _OID;
  List<Products>? get products => _products;
  bool? get isPrescriptionRequired => _isPrescriptionRequired;
  bool? get hasPrescription => _hasPrescription;
  List<dynamic>? get prescriptionLink => _prescriptionLink;
  String? get orderFor => _orderFor;
  String? get patientName => _patientName;
  String? get paymentId => _paymentId;
  List<String>? get cartIds => _cartIds;
  String? get couponId => _couponId;
  PaymentSummary? get paymentSummary => _paymentSummary;
  String? get paymentMethod => _paymentMethod;
  AddressData? get address => _address;
  String? get paymentStatus => _paymentStatus;
  bool? get isAvailableForRepayment => _isAvailableForRepayment;
  bool? get isAvailableForCancellation => _isAvailableForCancellation;
  String? get orderStatus => _orderStatus;
  bool? get isAvailableForReturn => _isAvailableForReturn;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get cancelStatus => _cancelStatus;
  String? get returnStatus => _returnStatus;
  ShipmentDetails? get shipmentDetails => _shipmentDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['OID'] = _OID;
    if (_products != null) {
      map['products'] = _products?.map((v) => v.toJson()).toList();
    }
    map['cartIds'] = _cartIds;
    map['couponId'] = _couponId;
    if (_paymentSummary != null) {
      map['paymentSummary'] = _paymentSummary?.toJson();
    }
    map['paymentMethod'] = _paymentMethod;
    if (_address != null) {
      map['address'] = _address?.toJson();
    }
    map['isPrescriptionRequired'] = _isPrescriptionRequired;
    map['hasPrescription'] = _hasPrescription;
    if (_prescriptionLink != null) {
      map['prescriptionLink'] = _prescriptionLink;
    }
    map['orderFor'] = _orderFor;
    map['patientName'] = _patientName;
    map['paymentId'] = _paymentId;
    map['paymentStatus'] = _paymentStatus;
    map['isAvailableForRepayment'] = _isAvailableForRepayment;
    map['isAvailableForCancellation'] = _isAvailableForCancellation;
    map['orderStatus'] = _orderStatus;
    map['isAvailableForReturn'] = _isAvailableForReturn;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['cancelStatus'] = _cancelStatus;
    map['returnStatus'] = _returnStatus;
    if (_shipmentDetails != null) {
      map['shipmentDetails'] = _shipmentDetails?.toJson();
    }
    return map;
  }
}

class PaymentSummary {
  num? itemTotal;
  num? discountTotal;
  num? taxAndServiceCharge;
  num? cgst;
  num? sgst;
  num? totalGst;
  num? couponDiscount;
  num? cashbackAmount;
  num? shippingFee;
  num? codCharge;
  num? finalTotal;
  num? walletPayment;
  num? paymentGatewayAmount;
  String? paymentMethod;

  PaymentSummary({
    this.itemTotal,
    this.discountTotal,
    this.taxAndServiceCharge,
    this.cgst,
    this.sgst,
    this.totalGst,
    this.couponDiscount,
    this.cashbackAmount,
    this.shippingFee,
    this.codCharge,
    this.finalTotal,
    this.walletPayment,
    this.paymentGatewayAmount,
    this.paymentMethod,
  });

  PaymentSummary.fromJson(Map<String, dynamic> json) {
    itemTotal = json['itemTotal'];
    discountTotal = json['discountTotal'];
    taxAndServiceCharge = json['taxAndServiceCharge'];
    cgst = json['cgst'];
    sgst = json['sgst'];
    totalGst = json['totalGst'];
    couponDiscount = json['couponDiscount'];
    cashbackAmount = json['cashbackAmount'];
    shippingFee = json['shippingFee'];
    codCharge = json['codCharge'];
    finalTotal = json['finalTotal'];
    walletPayment = json['walletPayment'];
    paymentGatewayAmount = json['paymentGatewayAmount'];
    paymentMethod = json['paymentMethod'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['itemTotal'] = this.itemTotal;
    data['discountTotal'] = this.discountTotal;
    data['taxAndServiceCharge'] = this.taxAndServiceCharge;
    data['cgst'] = this.cgst;
    data['sgst'] = this.sgst;
    data['totalGst'] = this.totalGst;
    data['couponDiscount'] = this.couponDiscount;
    data['cashbackAmount'] = this.cashbackAmount;
    data['shippingFee'] = this.shippingFee;
    data['codCharge'] = this.codCharge;
    data['finalTotal'] = this.finalTotal;
    data['walletPayment'] = this.walletPayment;
    data['paymentGatewayAmount'] = this.paymentGatewayAmount;
    data['paymentMethod'] = this.paymentMethod;
    return data;
  }
}

class Products {
  Products({ProductData? productId, Dosage? dosage, String? variantId, num? quantity, num? priceAtPurchase, String? id, TrackingInfo? trackingInfo, MyReviewData? myReviewData}) {
    _productId = productId;
    _dosage = dosage;
    _variantId = variantId;
    _quantity = quantity;
    _priceAtPurchase = priceAtPurchase;
    _id = id;
    _trackingInfo = trackingInfo;
    _myReviewData = myReviewData;
  }

  Products.fromJson(dynamic json) {
    _productId = json['productId'] != null ? ProductData.fromJson(json['productId']) : null;
    _dosage = json['dosage'] != null ? Dosage.fromJson(json['dosage']) : null;
    _variantId = json['variantId'];
    _quantity = json['quantity'];
    _priceAtPurchase = json['priceAtPurchase'];
    _id = json['_id'];
    _trackingInfo = json['trackingInfo'] != null ? TrackingInfo.fromJson(json['trackingInfo']) : null;
    _myReviewData = json['myReviewData'] != null ? MyReviewData.fromJson(json['myReviewData']) : null;
  }
  ProductData? _productId;
  Dosage? _dosage;
  String? _variantId;
  num? _quantity;
  num? _priceAtPurchase;
  String? _id;
  TrackingInfo? _trackingInfo;
  MyReviewData? _myReviewData;

  ProductData? get productId => _productId;
  Dosage? get dosage => _dosage;
  String? get variantId => _variantId;
  num? get quantity => _quantity;
  num? get priceAtPurchase => _priceAtPurchase;
  String? get id => _id;
  TrackingInfo? get trackingInfo => _trackingInfo;
  MyReviewData? get myReviewData => _myReviewData;

  set setMyReviewData(MyReviewData? reviewData) => _myReviewData = reviewData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_productId != null) {
      map['productId'] = _productId?.toJson();
    }
    if (_dosage != null) {
      map['dosage'] = _dosage?.toJson();
    }
    map['variantId'] = _variantId;
    map['quantity'] = _quantity;
    map['priceAtPurchase'] = _priceAtPurchase;
    map['_id'] = _id;
    if (_trackingInfo != null) {
      map['trackingInfo'] = _trackingInfo?.toJson();
    }
    if (_myReviewData != null) {
      map['myReviewData'] = _myReviewData?.toJson();
    }
    return map;
  }
}

class TrackingInfo {
  TrackingInfo({String? trackingLink, String? carrier, String? trackingNumber, String? estimatedDeliveryDate, String? currentStatus}) {
    _trackingLink = trackingLink;
    _carrier = carrier;
    _trackingNumber = trackingNumber;
    _estimatedDeliveryDate = estimatedDeliveryDate;
    _currentStatus = currentStatus;
  }

  TrackingInfo.fromJson(dynamic json) {
    _trackingLink = json['trackingLink'];
    _carrier = json['carrier'];
    _trackingNumber = json['trackingNumber'];
    _estimatedDeliveryDate = json['estimatedDeliveryDate'];
    _currentStatus = json['currentStatus'];
  }
  String? _trackingLink;
  String? _carrier;
  String? _trackingNumber;
  String? _estimatedDeliveryDate;
  String? _currentStatus;

  String? get trackingLink => _trackingLink;
  String? get carrier => _carrier;
  String? get trackingNumber => _trackingNumber;
  String? get estimatedDeliveryDate => _estimatedDeliveryDate;
  String? get currentStatus => _currentStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['trackingLink'] = _trackingLink;
    map['carrier'] = _carrier;
    map['trackingNumber'] = _trackingNumber;
    map['estimatedDeliveryDate'] = _estimatedDeliveryDate;
    map['currentStatus'] = _currentStatus;

    return map;
  }
}

class ShipmentDetails {
  String? _callStatus;
  bool? _isPickupRequestedSend;
  String? _trackUrl;

  ShipmentDetails({String? callStatus, bool? isPickupRequestedSend, String? trackUrl}) {
    _callStatus = callStatus;
    _isPickupRequestedSend = isPickupRequestedSend;
    _trackUrl = trackUrl;
  }

  ShipmentDetails.fromJson(Map<String, dynamic> json) {
    _callStatus = json['callStatus'];
    _isPickupRequestedSend = json['isPickupRequestedSend'];
    _trackUrl = json['trackUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['callStatus'] = _callStatus;
    data['isPickupRequestedSend'] = _isPickupRequestedSend;
    data['trackUrl'] = _trackUrl;
    return data;
  }

  String? get callStatus => _callStatus;
  bool? get isPickupRequestedSend => _isPickupRequestedSend;
  String? get trackUrl => _trackUrl;
}

class Dosage {
  int? morning;
  int? afternoon;
  int? night;

  Dosage({this.morning, this.afternoon, this.night});

  Dosage.fromJson(Map<String, dynamic> json) {
    morning = json['morning'];
    afternoon = json['afternoon'];
    night = json['night'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['morning'] = this.morning;
    data['afternoon'] = this.afternoon;
    data['night'] = this.night;
    return data;
  }
}
