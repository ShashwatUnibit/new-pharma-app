import 'package:drHeals/data/models/prescriptionOrder.model.dart';

class ClearPrescriptionModel {
  String? status;
  String? message;
  PrescriptionOrderData? data;

  ClearPrescriptionModel({this.status, this.message, this.data});

  ClearPrescriptionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new PrescriptionOrderData.fromJson(json['data']) : null;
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