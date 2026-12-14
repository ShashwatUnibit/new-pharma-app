class AstrologerModel {
  String? status;
  String? message;
  List<AstrologerData>? data;

  AstrologerModel({this.status, this.message, this.data});

  factory AstrologerModel.fromJson(Map<String, dynamic> json) => AstrologerModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] != null ? List<AstrologerData>.from(json["data"].map((x) => AstrologerData.fromJson(x))) : null,
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.map((x) => x.toJson()).toList()};
}

class AstrologerData {
  String? id;
  String? username;
  String? mobile;
  String? gender;
  String? currentStatus;
  List<String>? languages;
  List<String>? skills;
  List<String>? categoryIds;
  num? experienceYears;
  String? bio;
  String? profilePicture;
  List<String>? galleryImages;
  num? wallet;
  num? rating;
  num? totalReviews;
  TotalSessions? totalSessions;
  String? status;
  Pricing? pricing;
  Kyc? kyc;
  String? deviceId;
  String? deviceType;
  String? fcmToken;
  String? createdAt;
  String? updatedAt;
  String? lastLogin;

  AstrologerData({
    this.id,
    this.username,
    this.mobile,
    this.gender,
    this.currentStatus,
    this.languages,
    this.skills,
    this.categoryIds,
    this.experienceYears,
    this.bio,
    this.profilePicture,
    this.galleryImages,
    this.wallet,
    this.rating,
    this.totalReviews,
    this.totalSessions,
    this.status,
    this.pricing,
    this.kyc,
    this.deviceId,
    this.deviceType,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.lastLogin,
  });

  factory AstrologerData.fromJson(Map<String, dynamic> json) => AstrologerData(
    id: json["_id"],
    username: json["username"],
    mobile: json["mobile"],
    gender: json["gender"],
    currentStatus: json["currentStatus"],
    languages: json["languages"] != null ? List<String>.from(json["languages"]) : [],
    skills: json["skills"] != null ? List<String>.from(json["skills"]) : [],
    categoryIds: json["categoryIds"] != null ? List<String>.from(json["categoryIds"]) : [],
    experienceYears: json["experienceYears"],
    bio: json["bio"],
    profilePicture: json["profilePicture"],
    galleryImages: json["galleryImages"] != null ? List<String>.from(json["galleryImages"]) : [],
    wallet: json["wallet"],
    rating: json["rating"],
    totalReviews: json["totalReviews"],
    totalSessions: json["totalSessions"] != null ? TotalSessions.fromJson(json["totalSessions"]) : null,
    status: json["status"],
    pricing: json["pricing"] != null ? Pricing.fromJson(json["pricing"]) : null,
    kyc: json["kyc"] != null ? Kyc.fromJson(json["kyc"]) : null,
    deviceId: json["deviceId"],
    deviceType: json["deviceType"],
    fcmToken: json["fcmToken"],
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    lastLogin: json["lastLogin"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "username": username,
    "mobile": mobile,
    "gender": gender,
    "currentStatus": currentStatus,
    "languages": languages,
    "skills": skills,
    "categoryIds": categoryIds,
    "experienceYears": experienceYears,
    "bio": bio,
    "profilePicture": profilePicture,
    "galleryImages": galleryImages,
    "wallet": wallet,
    "rating": rating,
    "totalReviews": totalReviews,
    "totalSessions": totalSessions?.toJson(),
    "status": status,
    "pricing": pricing?.toJson(),
    "kyc": kyc?.toJson(),
    "deviceId": deviceId,
    "deviceType": deviceType,
    "fcmToken": fcmToken,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "lastLogin": lastLogin,
  };
}

// -------------------------------------------------------------

class TotalSessions {
  SessionCount? chat;
  SessionCount? call;

  TotalSessions({this.chat, this.call});

  factory TotalSessions.fromJson(Map<String, dynamic> json) => TotalSessions(
    chat: json["chat"] != null ? SessionCount.fromJson(json["chat"]) : null,
    call: json["call"] != null ? SessionCount.fromJson(json["call"]) : null,
  );

  Map<String, dynamic> toJson() => {"chat": chat?.toJson(), "call": call?.toJson()};
}

class SessionCount {
  num? accepted;
  num? rejected;
  num? pending;

  SessionCount({this.accepted, this.rejected, this.pending});

  factory SessionCount.fromJson(Map<String, dynamic> json) =>
      SessionCount(accepted: json["accepted"], rejected: json["rejected"], pending: json["pending"]);

  Map<String, dynamic> toJson() => {"accepted": accepted, "rejected": rejected, "pending": pending};
}

// -------------------------------------------------------------

class Pricing {
  num? chatPerMinute;
  num? voicePerMinute;
  num? videoPerMinute;
  num? chatPerMinuteDiscounted;
  num? voicePerMinuteDiscounted;
  num? videoPerMinuteDiscounted;
  bool? isChatEnabled;
  bool? isVoiceCallEnabled;
  bool? isVideoCallEnabled;

  Pricing({
    this.chatPerMinute,
    this.voicePerMinute,
    this.videoPerMinute,
    this.chatPerMinuteDiscounted,
    this.voicePerMinuteDiscounted,
    this.videoPerMinuteDiscounted,
    this.isChatEnabled,
    this.isVoiceCallEnabled,
    this.isVideoCallEnabled,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) => Pricing(
    chatPerMinute: json["chatPerMinute"],
    voicePerMinute: json["voicePerMinute"],
    videoPerMinute: json["videoPerMinute"],
    chatPerMinuteDiscounted: json["chatPerMinuteDiscounted"],
    voicePerMinuteDiscounted: json["voicePerMinuteDiscounted"],
    videoPerMinuteDiscounted: json["videoPerMinuteDiscounted"],
    isChatEnabled: json["isChatEnabled"],
    isVoiceCallEnabled: json["isVoiceCallEnabled"],
    isVideoCallEnabled: json["isVideoCallEnabled"],
  );

  Map<String, dynamic> toJson() => {
    "chatPerMinute": chatPerMinute,
    "voicePerMinute": voicePerMinute,
    "videoPerMinute": videoPerMinute,
    "chatPerMinuteDiscounted": chatPerMinuteDiscounted,
    "voicePerMinuteDiscounted": voicePerMinuteDiscounted,
    "videoPerMinuteDiscounted": videoPerMinuteDiscounted,
    "isChatEnabled": isChatEnabled,
    "isVoiceCallEnabled": isVoiceCallEnabled,
    "isVideoCallEnabled": isVideoCallEnabled,
  };
}

class Kyc {
  String? govtIdUrl;
  String? panCardUrl;
  String? bankAccountMasked;
  bool? verified;

  Kyc({this.govtIdUrl, this.panCardUrl, this.bankAccountMasked, this.verified});

  factory Kyc.fromJson(Map<String, dynamic> json) =>
      Kyc(govtIdUrl: json["govtIdUrl"], panCardUrl: json["panCardUrl"], bankAccountMasked: json["bankAccountMasked"], verified: json["verified"]);

  Map<String, dynamic> toJson() => {"govtIdUrl": govtIdUrl, "panCardUrl": panCardUrl, "bankAccountMasked": bankAccountMasked, "verified": verified};
}
