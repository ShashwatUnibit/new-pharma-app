class PaymentModel {
  String? status;
  String? message;
  PaymentData? data;

  PaymentModel({this.status, this.message, this.data});

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      PaymentModel(status: json["status"], message: json["message"], data: json["data"] != null ? PaymentData.fromJson(json["data"]) : null);

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class PaymentData {
  String? paymentId;
  String? paymentChannel;
  String? token;
  String? merchantOrderId;
  String? orderId;

  PaymentData({this.paymentId, this.paymentChannel, this.token, this.merchantOrderId, this.orderId});

  factory PaymentData.fromJson(Map<String, dynamic> json) => PaymentData(
    paymentId: json["paymentId"],
    paymentChannel: json["paymentChannel"],
    token: json["token"],
    merchantOrderId: json["merchantOrderId"],
    orderId: json["orderId"],
  );

  Map<String, dynamic> toJson() => {
    "paymentId": paymentId,
    "paymentChannel": paymentChannel,
    "token": token,
    "merchantOrderId": merchantOrderId,
    "orderId": orderId,
  };
}
