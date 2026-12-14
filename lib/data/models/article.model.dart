class ArticleModel {
  String? status;
  String? message;
  List<ArticleData>? data;

  ArticleModel({this.status, this.message, this.data});

  ArticleModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ArticleData>[];
      if (json['data'] is List) {
        for (var v in json['data']) {
          data!.add(ArticleData.fromJson(v));
        }
      } else if (json['data'] is Map<String, dynamic>) {
        data!.add(ArticleData.fromJson(json['data']));
      }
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

class ArticleData {
  String? sId;
  String? title;
  String? category;
  ImagesAndMedia? imagesAndMedia;
  List<String>? images;
  String? writtenBy;
  String? readingTime;
  String? description;
  List<String>? hashtags;
  bool? isDeleted;
  List<String>? tags;
  List<String>? views;
  String? updatedAt;
  String? url;

  ArticleData({
    this.sId,
    this.title,
    this.category,
    this.imagesAndMedia,
    this.images,
    this.writtenBy,
    this.readingTime,
    this.description,
    this.hashtags,
    this.isDeleted,
    this.tags,
    this.views,
    this.updatedAt,
    this.url,
  });

  ArticleData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    category = json['category'];
    imagesAndMedia = json['imagesAndMedia'] != null ? new ImagesAndMedia.fromJson(json['imagesAndMedia']) : null;
    images = json['images'] != null ? List<String>.from(json['images']) : [];
    writtenBy = json['writtenBy'];
    readingTime = json['readingTime'];
    description = json['description'];
    hashtags = json['hashtags'] != null ? List<String>.from(json['hashtags']) : [];
    isDeleted = json['isDeleted'];
    tags = json['tags'] != null ? List<String>.from(json['tags']) : [];
    views = json['views'] != null ? List<String>.from(json['views']) : [];
    updatedAt = json['updatedAt'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['category'] = this.category;
    if (this.imagesAndMedia != null) {
      data['imagesAndMedia'] = this.imagesAndMedia!.toJson();
    }
    data['images'] = this.images;
    data['writtenBy'] = this.writtenBy;
    data['readingTime'] = this.readingTime;
    data['description'] = this.description;
    data['hashtags'] = this.hashtags;
    data['isDeleted'] = this.isDeleted;
    data['tags'] = this.tags;
    data['views'] = this.views;
    data['updatedAt'] = this.updatedAt;
    data['url'] = this.url;
    return data;
  }
}

class ImagesAndMedia {
  String? thumbnailImage;
  List<Images>? images;
  List<Videos>? videos;

  ImagesAndMedia({this.thumbnailImage, this.images, this.videos});

  ImagesAndMedia.fromJson(Map<String, dynamic> json) {
    thumbnailImage = json['thumbnailImage'];
    if (json['images'] != null && json['images'] is List) {
      images = (json['images'] as List).map((v) => Images.fromJson(v)).toList();
    }
    if (json['videos'] != null && json['videos'] is List) {
      videos = (json['videos'] as List).map((v) => Videos.fromJson(v)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['thumbnailImage'] = this.thumbnailImage;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    if (this.videos != null) {
      data['videos'] = this.videos!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? url;
  String? altText;
  bool? isPrimary;
  num? order;

  Images({this.url, this.altText, this.isPrimary, this.order});

  Images.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    altText = json['altText'];
    isPrimary = json['isPrimary'];
    order = json['order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['altText'] = this.altText;
    data['isPrimary'] = this.isPrimary;
    data['order'] = this.order;
    return data;
  }
}

class Videos {
  String? url;
  String? thumbnail;
  num? duration;
  String? name;
  num? order;

  Videos({this.url, this.thumbnail, this.duration, this.name, this.order});

  Videos.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    thumbnail = json['thumbnail'];
    duration = json['duration'];
    name = json['name'];
    order = json['order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['thumbnail'] = this.thumbnail;
    data['duration'] = this.duration;
    data['name'] = this.name;
    data['order'] = this.order;
    return data;
  }
}
