class WalletRechargeModel {
  String? status;
  String? message;
  WalletRechargeData? data;

  WalletRechargeModel({this.status, this.message, this.data});

  WalletRechargeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new WalletRechargeData.fromJson(json['data']) : null;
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

class WalletRechargeData {
  String? id;
  String? secretKey;
  String? paymentId;
  String? paymentChannel;
  String? orderId;
  int? amount;

  WalletRechargeData({this.id, this.secretKey, this.paymentId, this.paymentChannel, this.orderId, this.amount});

  WalletRechargeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    secretKey = json['secretKey'];
    paymentId = json['paymentId'];
    paymentChannel = json['paymentChannel'];
    orderId = json['orderId'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['secretKey'] = this.secretKey;
    data['paymentId'] = this.paymentId;
    data['paymentChannel'] = this.paymentChannel;
    data['orderId'] = this.orderId;
    data['amount'] = this.amount;
    return data;
  }
}
