class ChatSessionHistoryResponse {
  final String? status;
  final String? message;
  final ChatSessionHistoryData? data;

  ChatSessionHistoryResponse({this.status, this.message, this.data});

  factory ChatSessionHistoryResponse.fromJson(Map<String, dynamic> json) {
    return ChatSessionHistoryResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? ChatSessionHistoryData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message, 'data': data?.toJson()};
  }
}

class ChatSessionHistoryData {
  final List<ChatSession>? sessions;

  ChatSessionHistoryData({this.sessions});

  factory ChatSessionHistoryData.fromJson(Map<String, dynamic> json) {
    return ChatSessionHistoryData(sessions: json['sessions'] != null ? (json['sessions'] as List).map((e) => ChatSession.fromJson(e)).toList() : []);
  }

  Map<String, dynamic> toJson() {
    return {'sessions': sessions?.map((e) => e.toJson()).toList()};
  }
}

class ChatSession {
  final String? id;
  final Astrologer? astrologer;
  final String? chatProfileId;
  final String? status;
  final num? pricePerMinute;
  final num? userUnreadCount;
  final String? startedAt;
  final String? acceptedAt;
  final LastMessage? lastMessage;
  final num? billableDurationInSeconds;
  final String? endReason;
  final String? endedAt;
  final num? totalAmount;
  final num? totalDurationInSeconds;

  ChatSession({
    this.id,
    this.astrologer,
    this.chatProfileId,
    this.status,
    this.pricePerMinute,
    this.userUnreadCount,
    this.startedAt,
    this.acceptedAt,
    this.lastMessage,
    this.billableDurationInSeconds,
    this.endReason,
    this.endedAt,
    this.totalAmount,
    this.totalDurationInSeconds,
  });

  factory ChatSession.fromJson(Map<String, dynamic> json) {
    return ChatSession(
      id: json['_id'],
      astrologer: json['astrologerId'] != null ? Astrologer.fromJson(json['astrologerId']) : null,
      chatProfileId: json['chatProfileId'],
      status: json['status'],
      pricePerMinute: json['pricePerMinute'],
      userUnreadCount: json['userUnreadCount'],
      startedAt: json['startedAt'],
      acceptedAt: json['acceptedAt'],
      lastMessage: json['lastMessageId'] != null ? LastMessage.fromJson(json['lastMessageId']) : null,
      billableDurationInSeconds: json['billableDurationInSeconds'],
      endReason: json['endReason'],
      endedAt: json['endedAt'],
      totalAmount: json['totalAmount'],
      totalDurationInSeconds: json['totalDurationInSeconds'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'astrologerId': astrologer?.toJson(),
      'chatProfileId': chatProfileId,
      'status': status,
      'pricePerMinute': pricePerMinute,
      'userUnreadCount': userUnreadCount,
      'startedAt': startedAt,
      'acceptedAt': acceptedAt,
      'lastMessageId': lastMessage?.toJson(),
      'billableDurationInSeconds': billableDurationInSeconds,
      'endReason': endReason,
      'endedAt': endedAt,
      'totalAmount': totalAmount,
      'totalDurationInSeconds': totalDurationInSeconds,
    };
  }
}

class Astrologer {
  final String? id;
  final String? username;
  final String? profilePicture;

  Astrologer({this.id, this.username, this.profilePicture});

  factory Astrologer.fromJson(Map<String, dynamic> json) {
    return Astrologer(id: json['_id'], username: json['username'], profilePicture: json['profilePicture']);
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'username': username, 'profilePicture': profilePicture};
  }
}

class LastMessage {
  final String? id;
  final String? message;
  final String? type;
  final String? createdAt;

  LastMessage({this.id, this.message, this.type, this.createdAt});

  factory LastMessage.fromJson(Map<String, dynamic> json) {
    return LastMessage(id: json['_id'], message: json['message'], type: json['type'], createdAt: json['createdAt']);
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'message': message, 'type': type, 'createdAt': createdAt};
  }
}
