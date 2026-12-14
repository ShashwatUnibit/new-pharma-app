class MessageDeliveryResponse {
  MessageDeliveryResponse({String? status, String? message, MessageDeliveryData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  MessageDeliveryResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? MessageDeliveryData.fromJson(json['data']) : null;
  }

  String? _status;
  String? _message;
  MessageDeliveryData? _data;

  String? get status => _status;
  String? get message => _message;
  MessageDeliveryData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data!.toJson();
    }
    return map;
  }
}

class MessageDeliveryData {
  MessageDeliveryData({
    String? chatSessionId,
    String? senderId,
    String? receiverId,
    String? message,
    String? type,
    String? status,
    String? id,
    String? createdAt,
    String? updatedAt,
    String? tempMessageId,
  }) {
    _chatSessionId = chatSessionId;
    _senderId = senderId;
    _receiverId = receiverId;
    _message = message;
    _type = type;
    _status = status;
    _id = id;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _tempMessageId = tempMessageId;
  }

  MessageDeliveryData.fromJson(dynamic json) {
    _chatSessionId = json['chatSessionId'];
    _senderId = json['senderId'];
    _receiverId = json['receiverId'];
    _message = json['message'];
    _type = json['type'];
    _status = json['status'];
    _id = json['_id'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _tempMessageId = json['tempMessageId'];
  }

  String? _chatSessionId;
  String? _senderId;
  String? _receiverId;
  String? _message;
  String? _type;
  String? _status;
  String? _id;
  String? _createdAt;
  String? _updatedAt;
  String? _tempMessageId;

  String? get chatSessionId => _chatSessionId;
  String? get senderId => _senderId;
  String? get receiverId => _receiverId;
  String? get message => _message;
  String? get type => _type;
  String? get status => _status;
  String? get id => _id;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get tempMessageId => _tempMessageId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['chatSessionId'] = _chatSessionId;
    map['senderId'] = _senderId;
    map['receiverId'] = _receiverId;
    map['message'] = _message;
    map['type'] = _type;
    map['status'] = _status;
    map['_id'] = _id;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['tempMessageId'] = _tempMessageId;
    return map;
  }
}
