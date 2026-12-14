class SingleArticleModel {
  String? status;
  String? message;
  SingleArticleData? data;

  SingleArticleModel({this.status, this.message, this.data});

  SingleArticleModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new SingleArticleData.fromJson(json['data']) : null;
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

class SingleArticleData {
  String? sId;
  String? title;
  String? category;
  List<String>? images;
  String? writtenBy;
  String? readingTime;
  int? views;
  String? description;
  List<String>? hashtags;
  List<String>? tags;
  String? status;
  bool? isActive;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;

  SingleArticleData({
    this.sId,
    this.title,
    this.category,
    this.images,
    this.writtenBy,
    this.readingTime,
    this.views,
    this.description,
    this.hashtags,
    this.tags,
    this.status,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });

  SingleArticleData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    category = json['category'];

    images = json['images'] != null
        ? List<String>.from(json['images'])
        : [];

    writtenBy = json['writtenBy'];
    readingTime = json['readingTime'];
    views = json['views'];
    description = json['description'];

    hashtags = json['hashtags'] != null
        ? List<String>.from(json['hashtags'])
        : [];

    tags = json['tags'] != null
        ? List<String>.from(json['tags'])
        : [];

    status = json['status'];
    isActive = json['isActive'];
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['_id'] = sId;
    data['title'] = title;
    data['category'] = category;
    data['images'] = images;
    data['writtenBy'] = writtenBy;
    data['readingTime'] = readingTime;
    data['views'] = views;
    data['description'] = description;
    data['hashtags'] = hashtags;
    data['tags'] = tags;
    data['status'] = status;
    data['isActive'] = isActive;
    data['isDeleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;

    return data;
  }
}
