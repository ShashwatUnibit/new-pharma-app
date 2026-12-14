class TurnCredentialsResponse {
  final String? status;
  final String? message;
  final TurnCredentialsData? data;

  TurnCredentialsResponse({this.status, this.message, this.data});

  factory TurnCredentialsResponse.fromJson(Map<String, dynamic> json) {
    return TurnCredentialsResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null ? null : TurnCredentialsData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message, 'data': data?.toJson()};
  }
}

class TurnCredentialsData {
  final List<Map<String, dynamic>> iceServers;

  TurnCredentialsData({required this.iceServers});

  factory TurnCredentialsData.fromJson(Map<String, dynamic> json) {
    return TurnCredentialsData(iceServers: (json['iceServers'] as List<dynamic>? ?? []).map((e) => Map<String, dynamic>.from(e as Map)).toList());
  }

  Map<String, dynamic> toJson() {
    return {'iceServers': iceServers.map((e) => Map<String, dynamic>.from(e)).toList()};
  }
}
