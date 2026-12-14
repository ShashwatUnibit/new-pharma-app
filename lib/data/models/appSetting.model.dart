class AppSettingModel {
  AppSettingModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  AppSettingModel.fromJson(dynamic json) {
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
  Data({Config? config}) {
    _config = config;
  }

  Data.fromJson(dynamic json) {
    _config = json['config'] != null ? Config.fromJson(json['config']) : null;
  }
  Config? _config;

  Config? get config => _config;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_config != null) {
      map['config'] = _config?.toJson();
    }
    return map;
  }
}

class Config {
  Config({
    String? pGUsed,
    String? defaultShippingPincode,
    String? appName,
    String? appVersion,
    String? platform,
    String? privacyPolicyUrl,
    String? termsOfServiceUrl,
    Support? support,
    List<Faq>? faq,
    SocialMediaLinks? socialMediaLinks,
    bool? maintenanceMode,
    String? maintenanceMessage,
    bool? forceUpdate,
    bool? softUpdate,
    String? appStoreUrl,
    String? playStoreUrl,
    String? apkDownloadUrl,
    num? platformFee,
    num? freeDeliveryOn,
    num? returnDay,
    num? retryHours,
    DeliveryIn? deliveryIn,
    CurrentlyViewingRange? currentlyViewingRange,
    num? joiningBonus,
    List<ShippingRates>? shippingRates,
    List<PaymentMethodOptions>? paymentMethodOptions,
    String? address,
    String? refundPolicyLink,
    String? returnPolicyLink,
    String? defaultShippingLocationName,
    String? privacyPolicy,
    String? termsAndConditions,
    String? returnPolicy,
    String? refundPolicy,
    num? gst,
    String? sosNumber,
    num? codCharge,
    num? referrerReward,
    num? referredUserReward,
  }) {
    _pGUsed = pGUsed;
    _defaultShippingPincode = defaultShippingPincode;
    _appName = appName;
    _appVersion = appVersion;
    _platform = platform;
    _privacyPolicyUrl = privacyPolicyUrl;
    _termsOfServiceUrl = termsOfServiceUrl;
    _support = support;
    _faq = faq;
    _socialMediaLinks = socialMediaLinks;
    _maintenanceMode = maintenanceMode;
    _maintenanceMessage = maintenanceMessage;
    _forceUpdate = forceUpdate;
    _softUpdate = softUpdate;
    _appStoreUrl = appStoreUrl;
    _playStoreUrl = playStoreUrl;
    _apkDownloadUrl = apkDownloadUrl;
    _platformFee = platformFee;
    _freeDeliveryOn = freeDeliveryOn;
    _returnDay = returnDay;
    _retryHours = retryHours;
    _deliveryIn = deliveryIn;
    _currentlyViewingRange = currentlyViewingRange;
    _joiningBonus = joiningBonus;
    _shippingRates = shippingRates;
    _paymentMethodOptions = paymentMethodOptions;
    _address = address;
    _refundPolicyLink = refundPolicyLink;
    _returnPolicyLink = returnPolicyLink;
    _defaultShippingLocationName = defaultShippingLocationName;
    _privacyPolicy = privacyPolicy;
    _termsAndConditions = termsAndConditions;
    _returnPolicy = returnPolicy;
    _refundPolicy = refundPolicy;
    _gst = gst;
    _sosNumber = sosNumber;
    _codCharge = codCharge;
    _referrerReward = referrerReward;
    _referredUserReward = referredUserReward;
  }

  Config.fromJson(dynamic json) {
    _pGUsed = json['PGUsed'];
    _defaultShippingPincode = json['defaultShippingPincode'];
    _appName = json['appName'];
    _appVersion = json['appVersion'];
    _platform = json['platform'];
    _privacyPolicyUrl = json['privacyPolicyUrl'];
    _termsOfServiceUrl = json['termsOfServiceUrl'];
    _support = json['support'] != null ? Support.fromJson(json['support']) : null;
    if (json['faq'] != null) {
      _faq = [];
      json['faq'].forEach((v) {
        _faq?.add(Faq.fromJson(v));
      });
    }
    _socialMediaLinks = json['socialMediaLinks'] != null ? SocialMediaLinks.fromJson(json['socialMediaLinks']) : null;
    _maintenanceMode = json['maintenanceMode'];
    _maintenanceMessage = json['maintenanceMessage'];
    _forceUpdate = json['forceUpdate'];
    _softUpdate = json['softUpdate'];
    _appStoreUrl = json['appStoreUrl'];
    _playStoreUrl = json['playStoreUrl'];
    _apkDownloadUrl = json['apkDownloadUrl'];
    _platformFee = json['platformFee'];
    _freeDeliveryOn = json['freeDeliveryOn'];
    _returnDay = json['returnDay'];
    _retryHours = json['retryHours'];
    _deliveryIn = json['deliveryIn'] != null ? DeliveryIn.fromJson(json['deliveryIn']) : null;
    _currentlyViewingRange = json['currentlyViewingRange'] != null ? CurrentlyViewingRange.fromJson(json['currentlyViewingRange']) : null;
    _joiningBonus = json['joiningBonus'];
    if (json['shippingRates'] != null) {
      _shippingRates = [];
      json['shippingRates'].forEach((v) {
        _shippingRates?.add(ShippingRates.fromJson(v));
      });
    }
    if (json['paymentMethodOptions'] != null) {
      _paymentMethodOptions = [];
      json['paymentMethodOptions'].forEach((v) {
        _paymentMethodOptions?.add(PaymentMethodOptions.fromJson(v));
      });
    }
    _address = json['address'];
    _refundPolicyLink = json['refundPolicyLink'];
    _returnPolicyLink = json['returnPolicyLink'];
    _defaultShippingLocationName = json['defaultShippingLocationName'];
    _privacyPolicy = json['privacyPolicy'];
    _termsAndConditions = json['termsAndConditions'];
    _returnPolicy = json['returnPolicy'];
    _refundPolicy = json['refundPolicy'];
    _gst = json['gst'];
    _sosNumber = json['sosNumber'];
    _codCharge = json['codCharge'];
    _referrerReward = json['referrerReward'];
    _referredUserReward = json['referredUserReward'];
  }
  String? _pGUsed;
  String? _defaultShippingPincode;
  String? _appName;
  String? _appVersion;
  String? _platform;
  String? _privacyPolicyUrl;
  String? _termsOfServiceUrl;
  Support? _support;
  List<Faq>? _faq;
  SocialMediaLinks? _socialMediaLinks;
  bool? _maintenanceMode;
  String? _maintenanceMessage;
  bool? _forceUpdate;
  bool? _softUpdate;
  String? _appStoreUrl;
  String? _playStoreUrl;
  String? _apkDownloadUrl;
  num? _platformFee;
  num? _freeDeliveryOn;
  num? _returnDay;
  num? _retryHours;
  DeliveryIn? _deliveryIn;
  CurrentlyViewingRange? _currentlyViewingRange;
  num? _joiningBonus;
  List<ShippingRates>? _shippingRates;
  List<PaymentMethodOptions>? _paymentMethodOptions;
  String? _address;
  String? _refundPolicyLink;
  String? _returnPolicyLink;
  String? _defaultShippingLocationName;
  String? _privacyPolicy;
  String? _termsAndConditions;
  String? _returnPolicy;
  String? _refundPolicy;
  num? _gst;
  String? _sosNumber;
  num? _codCharge;
  num? _referrerReward;
  num? _referredUserReward;

  String? get pGUsed => _pGUsed;
  String? get defaultShippingPincode => _defaultShippingPincode;
  String? get appName => _appName;
  String? get appVersion => _appVersion;
  String? get platform => _platform;
  String? get privacyPolicyUrl => _privacyPolicyUrl;
  String? get termsOfServiceUrl => _termsOfServiceUrl;
  Support? get support => _support;
  List<Faq>? get faq => _faq;
  SocialMediaLinks? get socialMediaLinks => _socialMediaLinks;
  bool? get maintenanceMode => _maintenanceMode;
  String? get maintenanceMessage => _maintenanceMessage;
  bool? get forceUpdate => _forceUpdate;
  bool? get softUpdate => _softUpdate;
  String? get appStoreUrl => _appStoreUrl;
  String? get playStoreUrl => _playStoreUrl;
  String? get apkDownloadUrl => _apkDownloadUrl;
  num? get platformFee => _platformFee;
  num? get freeDeliveryOn => _freeDeliveryOn;
  num? get returnDay => _returnDay;
  num? get retryHours => _retryHours;
  DeliveryIn? get deliveryIn => _deliveryIn;
  CurrentlyViewingRange? get currentlyViewingRange => _currentlyViewingRange;
  num? get joiningBonus => _joiningBonus;
  List<ShippingRates>? get shippingRates => _shippingRates;
  List<PaymentMethodOptions>? get paymentMethodOptions => _paymentMethodOptions;
  String? get address => _address;
  String? get refundPolicyLink => _refundPolicyLink;
  String? get returnPolicyLink => _returnPolicyLink;
  String? get defaultShippingLocationName => _defaultShippingLocationName;
  String? get privacyPolicy => _privacyPolicy;
  String? get termsAndConditions => _termsAndConditions;
  String? get returnPolicy => _returnPolicy;
  String? get refundPolicy => _refundPolicy;
  num? get gst => _gst;
  String? get sosNumber => _sosNumber;
  num? get codCharge => _codCharge;
  num? get referrerReward => _referrerReward;
  num? get referredUserReward => _referredUserReward;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['PGUsed'] = _pGUsed;
    map['defaultShippingPincode'] = _defaultShippingPincode;
    map['appName'] = _appName;
    map['appVersion'] = _appVersion;
    map['platform'] = _platform;
    map['privacyPolicyUrl'] = _privacyPolicyUrl;
    map['termsOfServiceUrl'] = _termsOfServiceUrl;
    if (_support != null) {
      map['support'] = _support?.toJson();
    }
    if (_faq != null) {
      map['faq'] = _faq?.map((v) => v.toJson()).toList();
    }
    if (_socialMediaLinks != null) {
      map['socialMediaLinks'] = _socialMediaLinks?.toJson();
    }
    map['maintenanceMode'] = _maintenanceMode;
    map['maintenanceMessage'] = _maintenanceMessage;
    map['forceUpdate'] = _forceUpdate;
    map['softUpdate'] = _softUpdate;
    map['appStoreUrl'] = _appStoreUrl;
    map['playStoreUrl'] = _playStoreUrl;
    map['apkDownloadUrl'] = _apkDownloadUrl;
    map['platformFee'] = _platformFee;
    map['freeDeliveryOn'] = _freeDeliveryOn;
    map['returnDay'] = _returnDay;
    map['retryHours'] = _retryHours;
    if (_deliveryIn != null) {
      map['deliveryIn'] = _deliveryIn?.toJson();
    }
    if (_currentlyViewingRange != null) {
      map['currentlyViewingRange'] = _currentlyViewingRange?.toJson();
    }
    map['joiningBonus'] = _joiningBonus;
    if (_shippingRates != null) {
      map['shippingRates'] = _shippingRates?.map((v) => v.toJson()).toList();
    }
    if (_paymentMethodOptions != null) {
      map['paymentMethodOptions'] = _paymentMethodOptions?.map((v) => v.toJson()).toList();
    }
    map['address'] = _address;
    map['refundPolicyLink'] = _refundPolicyLink;
    map['returnPolicyLink'] = _returnPolicyLink;
    map['defaultShippingLocationName'] = _defaultShippingLocationName;
    map['privacyPolicy'] = _privacyPolicy;
    map['termsAndConditions'] = _termsAndConditions;
    map['returnPolicy'] = _returnPolicy;
    map['refundPolicy'] = _refundPolicy;
    map['gst'] = _gst;
    map['sosNumber'] = _sosNumber;
    map['codCharge'] = _codCharge;
    map['referrerReward'] = _referrerReward;
    map['referredUserReward'] = _referredUserReward;
    return map;
  }
}

class PaymentMethodOptions {
  PaymentMethodOptions({String? paymentMethod, bool? status, String? id}) {
    _paymentMethod = paymentMethod;
    _status = status;
    _id = id;
  }

  PaymentMethodOptions.fromJson(dynamic json) {
    _paymentMethod = json['paymentMethod'];
    _status = json['status'];
    _id = json['_id'];
  }
  String? _paymentMethod;
  bool? _status;
  String? _id;

  String? get paymentMethod => _paymentMethod;
  bool? get status => _status;
  String? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['paymentMethod'] = _paymentMethod;
    map['status'] = _status;
    map['_id'] = _id;
    return map;
  }
}

class ShippingRates {
  ShippingRates({num? startRange, num? endRange, num? shippingRate, String? id}) {
    _startRange = startRange;
    _endRange = endRange;
    _shippingRate = shippingRate;
    _id = id;
  }

  ShippingRates.fromJson(dynamic json) {
    _startRange = json['startRange'];
    _endRange = json['endRange'];
    _shippingRate = json['shippingRate'];
    _id = json['_id'];
  }
  num? _startRange;
  num? _endRange;
  num? _shippingRate;
  String? _id;

  num? get startRange => _startRange;
  num? get endRange => _endRange;
  num? get shippingRate => _shippingRate;
  String? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['startRange'] = _startRange;
    map['endRange'] = _endRange;
    map['shippingRate'] = _shippingRate;
    map['_id'] = _id;
    return map;
  }
}

class CurrentlyViewingRange {
  CurrentlyViewingRange({num? min, num? max}) {
    _min = min;
    _max = max;
  }

  CurrentlyViewingRange.fromJson(dynamic json) {
    _min = json['min'];
    _max = json['max'];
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

class DeliveryIn {
  DeliveryIn({num? min, num? max}) {
    _min = min;
    _max = max;
  }

  DeliveryIn.fromJson(dynamic json) {
    _min = json['min'];
    _max = json['max'];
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

class SocialMediaLinks {
  SocialMediaLinks({String? instagram, String? facebook, String? linkedin, String? youtube}) {
    _instagram = instagram;
    _facebook = facebook;
    _linkedin = linkedin;
    _youtube = youtube;
  }

  SocialMediaLinks.fromJson(dynamic json) {
    _instagram = json['instagram'];
    _facebook = json['facebook'];
    _linkedin = json['linkedin'];
    _youtube = json['youtube'];
  }
  String? _instagram;
  String? _facebook;
  String? _linkedin;
  String? _youtube;

  String? get instagram => _instagram;
  String? get facebook => _facebook;
  String? get linkedin => _linkedin;
  String? get youtube => _youtube;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['instagram'] = _instagram;
    map['facebook'] = _facebook;
    map['linkedin'] = _linkedin;
    map['youtube'] = _youtube;
    return map;
  }
}

class Faq {
  Faq({String? question, String? answer}) {
    _question = question;
    _answer = answer;
  }

  Faq.fromJson(dynamic json) {
    _question = json['question'];
    _answer = json['answer'];
  }
  String? _question;
  String? _answer;

  String? get question => _question;
  String? get answer => _answer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['question'] = _question;
    map['answer'] = _answer;
    return map;
  }
}

class Support {
  Support({String? email, String? whatsapp, String? call}) {
    _email = email;
    _whatsapp = whatsapp;
    _call = call;
  }

  Support.fromJson(dynamic json) {
    _email = json['email'];
    _whatsapp = json['whatsapp'];
    _call = json['call'];
  }
  String? _email;
  String? _whatsapp;
  String? _call;

  String? get email => _email;
  String? get whatsapp => _whatsapp;
  String? get call => _call;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['whatsapp'] = _whatsapp;
    map['call'] = _call;
    return map;
  }
}
