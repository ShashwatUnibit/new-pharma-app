class HomeReviewModel {
  String? status;
  String? message;
  List<ReviewData>? data;

  HomeReviewModel({this.status, this.message, this.data});

  HomeReviewModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ReviewData>[];
      json['data'].forEach((v) {
        data!.add(new ReviewData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReviewData {
  String? sId;
  String? name;
  String? title;
  String? comment;
  num? duration;
  String? thumbnailImage;
  String? reviewType;
  String? url;
  bool? isDeleted;

  ReviewData({this.sId, this.name, this.title, this.comment, this.duration, this.thumbnailImage, this.reviewType, this.url, this.isDeleted});

  ReviewData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    title = json['title'];
    comment = json['comment'];
    duration = json['duration'];
    thumbnailImage = json['thumbnailImage'];
    reviewType = json['reviewType'];
    url = json['url'];
    isDeleted = json['isDeleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['title'] = this.title;
    data['comment'] = this.comment;
    data['duration'] = this.duration;
    data['thumbnailImage'] = this.thumbnailImage;
    data['reviewType'] = this.reviewType;
    data['url'] = this.url;
    data['isDeleted'] = this.isDeleted;
    return data;
  }
}
