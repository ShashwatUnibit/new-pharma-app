import 'package:drHeals/data/models/socket/message.model.dart';

class OldMessagesResponse {
  final String? status;
  final String? message;
  final List<MessageData>? data;

  OldMessagesResponse({this.status, this.message, this.data});

  factory OldMessagesResponse.fromJson(Map<String, dynamic> json) {
    return OldMessagesResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? (json['data'] as List).map((e) => MessageData.fromJson(e)).toList() : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message, 'data': data?.map((e) => e.toJson()).toList()};
  }
}
