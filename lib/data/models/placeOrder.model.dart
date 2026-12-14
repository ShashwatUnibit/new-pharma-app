class PlaceOrderModel {
  String? status;
  String? message;
  PlaceOrderData? data;

  PlaceOrderModel({this.status, this.message, this.data});

  PlaceOrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new PlaceOrderData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class PlaceOrderData {
  String? orderId;
  String? OID;
  PaymentSummary? paymentSummary;
  GatewayPaymentData? gatewayPaymentData;
  String? id;
  String? secretKey;
  String? status;

  PlaceOrderData({this.orderId, this.OID, this.paymentSummary, this.gatewayPaymentData, this.id, this.secretKey, this.status});

  PlaceOrderData.fromJson(Map<String, dynamic> json) {
    orderId = json['orderId'];
    OID = json['OID'];
    paymentSummary = json['paymentSummary'] != null ? PaymentSummary.fromJson(json['paymentSummary']) : null;
    gatewayPaymentData = json['gatewayPaymentData'] != null ? GatewayPaymentData.fromJson(json['gatewayPaymentData']) : null;
    id = json['id'];
    secretKey = json['secretKey'];
    status = json['status'];
  }

  String? get getOrderId => orderId;
  String? get getOID => OID;
  PaymentSummary? get getPaymentSummary => paymentSummary;
  GatewayPaymentData? get getGatewayPaymentData => gatewayPaymentData;
  String? get getId => id;
  String? get getSecretKey => secretKey;
  String? get getStatus => status;

  // Setter
  set setOrderStatus(String value) => status = value;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['orderId'] = orderId;
    data['OID'] = OID;
    if (paymentSummary != null) {
      data['paymentSummary'] = paymentSummary!.toJson();
    }
    if (gatewayPaymentData != null) {
      data['gatewayPaymentData'] = gatewayPaymentData!.toJson();
    }
    data['id'] = id;
    data['secretKey'] = secretKey;
    data['status'] = status;
    return data;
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
    data['finalTotal'] = this.finalTotal;
    data['walletPayment'] = this.walletPayment;
    data['paymentGatewayAmount'] = this.paymentGatewayAmount;
    data['paymentMethod'] = this.paymentMethod;
    return data;
  }
}

class GatewayPaymentData {
  String? paymentId;
  String? paymentChannel;
  String? orderId;

  GatewayPaymentData({this.paymentId, this.paymentChannel, this.orderId});

  GatewayPaymentData.fromJson(Map<String, dynamic> json) {
    paymentId = json['paymentId'];
    paymentChannel = json['paymentChannel'];
    orderId = json['orderId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['paymentId'] = this.paymentId;
    data['paymentChannel'] = this.paymentChannel;
    data['orderId'] = this.orderId;
    return data;
  }
}
