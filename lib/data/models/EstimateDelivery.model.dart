class EstimateDeliveryModel {
  EstimateDeliveryModel({
      String? status, 
      String? message, 
      Data? data,}){
    _status = status;
    _message = message;
    _data = data;
}

  EstimateDeliveryModel.fromJson(dynamic json) {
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
  Data({
      String? estimatedDate, 
      DeliveryTime? deliveryTime,}){
    _estimatedDate = estimatedDate;
    _deliveryTime = deliveryTime;
}

  Data.fromJson(dynamic json) {
    _estimatedDate = json['estimatedDate'];
    _deliveryTime = json['deliveryTime'] != null ? DeliveryTime.fromJson(json['deliveryTime']) : null;
  }
  String? _estimatedDate;
  DeliveryTime? _deliveryTime;

  String? get estimatedDate => _estimatedDate;
  DeliveryTime? get deliveryTime => _deliveryTime;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['estimatedDate'] = _estimatedDate;
    if (_deliveryTime != null) {
      map['deliveryTime'] = _deliveryTime?.toJson();
    }
    return map;
  }

}

class DeliveryTime {
  DeliveryTime({
      String? time, 
      String? unit,}){
    _time = time;
    _unit = unit;
}

  DeliveryTime.fromJson(dynamic json) {
    _time = json['time'];
    _unit = json['unit'];
  }
  String? _time;
  String? _unit;

  String? get time => _time;
  String? get unit => _unit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['time'] = _time;
    map['unit'] = _unit;
    return map;
  }

}