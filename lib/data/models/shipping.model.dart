class ShippingModel {
  ShippingModel({String? status, String? message, ShippingData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  ShippingModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? ShippingData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  ShippingData? _data;

  String? get status => _status;
  String? get message => _message;
  ShippingData? get data => _data;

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

class ShippingData {
  ShippingData({num? totalShippingFee, EstimatedDeliveryTimeInDaysRange? estimatedDeliveryTimeInDaysRange}) {
    _totalShippingFee = totalShippingFee;
    _estimatedDeliveryTimeInDaysRange = estimatedDeliveryTimeInDaysRange;
  }

  ShippingData.fromJson(dynamic json) {
    _totalShippingFee = _parseNum(json['totalShippingFee']);
    _estimatedDeliveryTimeInDaysRange = json['estimatedDeliveryTimeInDaysRange'] != null
        ? EstimatedDeliveryTimeInDaysRange.fromJson(json['estimatedDeliveryTimeInDaysRange'])
        : null;
  }
  num? _totalShippingFee;
  EstimatedDeliveryTimeInDaysRange? _estimatedDeliveryTimeInDaysRange;

  num? get totalShippingFee => _totalShippingFee;
  EstimatedDeliveryTimeInDaysRange? get estimatedDeliveryTimeInDaysRange => _estimatedDeliveryTimeInDaysRange;

  set setTotalShippingFee(num fee) => _totalShippingFee = fee;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalShippingFee'] = _totalShippingFee;
    if (_estimatedDeliveryTimeInDaysRange != null) {
      map['estimatedDeliveryTimeInDaysRange'] = _estimatedDeliveryTimeInDaysRange?.toJson();
    }
    return map;
  }
}

class EstimatedDeliveryTimeInDaysRange {
  EstimatedDeliveryTimeInDaysRange({num? min, num? max}) {
    _min = min;
    _max = max;
  }

  EstimatedDeliveryTimeInDaysRange.fromJson(dynamic json) {
    _min = _parseNum(json['min']);
    _max = _parseNum(json['max']);
  }
  num? _min;
  num? _max;

  num? get min => _min;
  num? get max => _max;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['min'] = _min;
    map['max'] = _max;
    return map;
  }
}

num? _parseNum(dynamic value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) return num.tryParse(value);
  return null;
}