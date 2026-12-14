class UpdatePicModel {
  String? status;
  String? message;
  Data? data;

  UpdatePicModel({this.status, this.message, this.data});

  UpdatePicModel.fromJson(Map<String, dynamic> json) {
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
  List<String>? images;
  List<String>? videos;
  List<String>? pdfs;

  Data({this.images, this.videos, this.pdfs});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      images: json['images'] != null ? List<String>.from(json['images']) : [],
      videos: json['videos'] != null ? List<String>.from(json['videos']) : [],
      pdfs: json['pdfs'] != null ? List<String>.from(json['pdfs']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'images': images ?? [],
      'videos': videos ?? [],
      'pdfs': pdfs ?? [],
    };
  }
}
