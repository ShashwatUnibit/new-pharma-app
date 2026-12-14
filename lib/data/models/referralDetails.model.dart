class ReferralDetailsModel {
  String? status;
  String? message;
  Data? data;

  ReferralDetailsModel({this.status, this.message, this.data});

  ReferralDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  String? referralCode;
  int? referredUserReward;
  int? referrerReward;
  List<Result>? result;

  Data({this.referralCode, this.referredUserReward, this.referrerReward, this.result});

  Data.fromJson(Map<String, dynamic> json) {
    referralCode = json['referralCode'];
    referredUserReward = json['referredUserReward'];
    referrerReward = json['referrerReward'];
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(new Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['referralCode'] = this.referralCode;
    data['referredUserReward'] = this.referredUserReward;
    data['referrerReward'] = this.referrerReward;
    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  String? sId;
  Referrer? referrer;
  Referrer? referredUser;
  String? referralCode;
  num? rewardAmount;
  num? referrarRewardAmount;
  String? rewardStatus;
  String? rewardGivenAt;
  bool? firstBookingCompleted;
  String? createdAt;
  String? updatedAt;
  String? referralType;

  Result({
    this.sId,
    this.referrer,
    this.referredUser,
    this.referralCode,
    this.rewardAmount,
    this.referrarRewardAmount,
    this.rewardStatus,
    this.rewardGivenAt,
    this.firstBookingCompleted,
    this.createdAt,
    this.updatedAt,
    this.referralType,
  });

  Result.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    referrer = json['referrer'] != null ? new Referrer.fromJson(json['referrer']) : null;
    referredUser = json['referredUser'] != null ? new Referrer.fromJson(json['referredUser']) : null;
    referralCode = json['referralCode'];
    rewardAmount = json['rewardAmount'];
    referrarRewardAmount = json['referrarRewardAmount'];
    rewardStatus = json['rewardStatus'];
    rewardGivenAt = json['rewardGivenAt'];
    firstBookingCompleted = json['firstBookingCompleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    referralType = json['referralType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.referrer != null) {
      data['referrer'] = this.referrer!.toJson();
    }
    if (this.referredUser != null) {
      data['referredUser'] = this.referredUser!.toJson();
    }
    data['referralCode'] = this.referralCode;
    data['rewardAmount'] = this.rewardAmount;
    data['referrarRewardAmount'] = this.referrarRewardAmount;
    data['rewardStatus'] = this.rewardStatus;
    data['rewardGivenAt'] = this.rewardGivenAt;
    data['firstBookingCompleted'] = this.firstBookingCompleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['referralType'] = this.referralType;
    return data;
  }
}

class Referrer {
  String? sId;
  String? name;

  Referrer({this.sId, this.name});

  Referrer.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    return data;
  }
}
