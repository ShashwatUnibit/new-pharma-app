class PrescriptionCartModel {
  String? status;
  String? message;
  List<PrescriptionCartData>? data;

  PrescriptionCartModel({this.status, this.message, this.data});

  PrescriptionCartModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PrescriptionCartData>[];
      json['data'].forEach((v) {
        data!.add(new PrescriptionCartData.fromJson(v));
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

class PrescriptionCartData {
  String? sId;
  String? userId;
  ProductId? productId;
  bool? addedByAdmin;
  bool? isPrescribed;
  String? prescriptionId;
  String? hashId;
  num? quantity;
  num? discountPercentage;
  bool? isRemoved;
  bool? adminRemoved;
  String? get id => sId;
  set setQuantity(num? qty) => quantity = qty;

  String? createdAt;
  String? updatedAt;

  PrescriptionCartData({
    this.sId,
    this.userId,
    this.productId,
    this.addedByAdmin,
    this.isPrescribed,
    this.prescriptionId,
    this.hashId,
    this.quantity,
    this.discountPercentage,
    this.isRemoved,
    this.adminRemoved,
    this.createdAt,
    this.updatedAt,
  });

  PrescriptionCartData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    productId = json['productId'] != null ? new ProductId.fromJson(json['productId']) : null;
    addedByAdmin = json['addedByAdmin'];
    isPrescribed = json['isPrescribed'];
    prescriptionId = json['prescriptionId'];
    hashId = json['hashId'];
    quantity = json['quantity'];
    discountPercentage = json['discountPercentage'];
    isRemoved = json['isRemoved'];
    adminRemoved = json['adminRemoved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    if (this.productId != null) {
      data['productId'] = this.productId!.toJson();
    }
    data['addedByAdmin'] = this.addedByAdmin;
    data['isPrescribed'] = this.isPrescribed;
    data['prescriptionId'] = this.prescriptionId;
    data['hashId'] = this.hashId;
    data['quantity'] = this.quantity;
    data['discountPercentage'] = this.discountPercentage;
    data['isRemoved'] = this.isRemoved;
    data['adminRemoved'] = this.adminRemoved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ProductId {
  String? sId;
  String? get id => sId;
  List<String>? categoryIds;
  bool? isSubstitute;
  String? brandName;
  Descriptions? descriptions;
  PricingAndOffers? pricingAndOffers;
  bool? hasVariants;
  Variants? variants;
  ImagesAndMedia? imagesAndMedia;
  Inventory? inventory;
  RatingsAndReviews? ratingsAndReviews;
  ShippingAndLogistics? shippingAndLogistics;
  Status? status;

  ProductId({
    this.sId,
    this.categoryIds,
    this.isSubstitute,
    this.brandName,
    this.descriptions,
    this.pricingAndOffers,
    this.hasVariants,
    this.variants,
    this.imagesAndMedia,
    this.inventory,
    this.ratingsAndReviews,
    this.shippingAndLogistics,
    this.status,
  });

  ProductId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryIds = json['categoryIds'].cast<String>();
    isSubstitute = json['isSubstitute'];
    brandName = json['brandName'];
    descriptions = json['descriptions'] != null ? new Descriptions.fromJson(json['descriptions']) : null;
    pricingAndOffers = json['pricingAndOffers'] != null ? new PricingAndOffers.fromJson(json['pricingAndOffers']) : null;
    hasVariants = json['hasVariants'];
    variants = json['variants'] != null ? new Variants.fromJson(json['variants']) : null;
    imagesAndMedia = json['imagesAndMedia'] != null ? new ImagesAndMedia.fromJson(json['imagesAndMedia']) : null;
    inventory = json['inventory'] != null ? new Inventory.fromJson(json['inventory']) : null;
    ratingsAndReviews = json['ratingsAndReviews'] != null ? new RatingsAndReviews.fromJson(json['ratingsAndReviews']) : null;
    shippingAndLogistics = json['shippingAndLogistics'] != null ? new ShippingAndLogistics.fromJson(json['shippingAndLogistics']) : null;
    status = json['status'] != null ? new Status.fromJson(json['status']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['categoryIds'] = this.categoryIds;
    data['isSubstitute'] = this.isSubstitute;
    data['brandName'] = this.brandName;
    if (this.descriptions != null) {
      data['descriptions'] = this.descriptions!.toJson();
    }
    if (this.pricingAndOffers != null) {
      data['pricingAndOffers'] = this.pricingAndOffers!.toJson();
    }
    data['hasVariants'] = this.hasVariants;
    if (this.variants != null) {
      data['variants'] = this.variants!.toJson();
    }
    if (this.imagesAndMedia != null) {
      data['imagesAndMedia'] = this.imagesAndMedia!.toJson();
    }
    if (this.inventory != null) {
      data['inventory'] = this.inventory!.toJson();
    }
    if (this.ratingsAndReviews != null) {
      data['ratingsAndReviews'] = this.ratingsAndReviews!.toJson();
    }
    if (this.shippingAndLogistics != null) {
      data['shippingAndLogistics'] = this.shippingAndLogistics!.toJson();
    }
    if (this.status != null) {
      data['status'] = this.status!.toJson();
    }
    return data;
  }
}

class Descriptions {
  String? name;
  String? get title => name;
  bool? isPrescriptionRequired;
  String? description;
  String? manufacturingDetails;
  String? safetyAdvice;
  List<String>? compositions;
  String? usage;
  String? packagingDetails;
  String? packSize;
  num? unitsPerPack;
  String? batch;
  String? hsn;
  String? expiryDate;

  Descriptions({
    this.name,
    this.isPrescriptionRequired,
    this.description,
    this.manufacturingDetails,
    this.safetyAdvice,
    this.compositions,
    this.usage,
    this.packagingDetails,
    this.packSize,
    this.unitsPerPack,
    this.batch,
    this.hsn,
    this.expiryDate,
  });

  Descriptions.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    isPrescriptionRequired = json['isPrescriptionRequired'];
    description = json['description'];
    manufacturingDetails = json['manufacturingDetails'];
    safetyAdvice = json['safetyAdvice'];
    compositions = json['compositions'].cast<String>();
    usage = json['usage'];
    packagingDetails = json['packagingDetails'];
    packSize = json['packSize'];
    unitsPerPack = json['unitsPerPack'];
    batch = json['batch'];
    hsn = json['hsn'];
    expiryDate = json['expiryDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['isPrescriptionRequired'] = this.isPrescriptionRequired;
    data['description'] = this.description;
    data['manufacturingDetails'] = this.manufacturingDetails;
    data['safetyAdvice'] = this.safetyAdvice;
    data['compositions'] = this.compositions;
    data['usage'] = this.usage;
    data['packagingDetails'] = this.packagingDetails;
    data['packSize'] = this.packSize;
    data['unitsPerPack'] = this.unitsPerPack;
    data['batch'] = this.batch;
    data['hsn'] = this.hsn;
    data['expiryDate'] = this.expiryDate;
    return data;
  }
}

class PricingAndOffers {
  num? price;
  num? sellingPrice;
  num? taxablePrice;
  num? discount;
  num? discountPercentage;
  num? gstPercentage;
  num? cgst;
  num? sgst;
  String? currency;
  String? currencySymbol;

  PricingAndOffers({this.price, this.sellingPrice, this.taxablePrice, this.discount, this.discountPercentage, this.gstPercentage, this.cgst, this.sgst, this.currency, this.currencySymbol});

  PricingAndOffers.fromJson(Map<String, dynamic> json) {
    price = json['price'];
    sellingPrice = json['sellingPrice'];
    taxablePrice = json['taxablePrice'];
    discount = json['discount'];
    discountPercentage = json['discountPercentage'];
    gstPercentage = json['gstPercentage'];
    cgst = json['cgst'];
    sgst = json['sgst'];
    currency = json['currency'];
    currencySymbol = json['currencySymbol'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['price'] = this.price;
    data['sellingPrice'] = this.sellingPrice;
    data['taxablePrice'] = this.taxablePrice;
    data['discount'] = this.discount;
    data['discountPercentage'] = this.discountPercentage;
    data['gstPercentage'] = this.gstPercentage;
    data['cgst'] = this.cgst;
    data['sgst'] = this.sgst;
    data['currency'] = this.currency;
    data['currencySymbol'] = this.currencySymbol;
    return data;
  }
}

class Variants {
  List<dynamic>? variantAttributes;
  List<dynamic>? variantOptions;

  Variants({this.variantAttributes, this.variantOptions});

  Variants.fromJson(Map<String, dynamic> json) {
    if (json['variantAttributes'] != null) {
      variantAttributes = List<dynamic>.from(json['variantAttributes']);
    }
    if (json['variantOptions'] != null) {
      variantOptions = List<dynamic>.from(json['variantOptions']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (variantAttributes != null) {
      data['variantAttributes'] = variantAttributes;
    }
    if (variantOptions != null) {
      data['variantOptions'] = variantOptions;
    }
    return data;
  }
}

class ImagesAndMedia {
  String? thumbnailImage;
  List<Images>? images;

  ImagesAndMedia({this.thumbnailImage, this.images});

  ImagesAndMedia.fromJson(Map<String, dynamic> json) {
    thumbnailImage = json['thumbnailImage'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['thumbnailImage'] = this.thumbnailImage;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? url;
  String? altText;
  bool? isPrimary;
  num? order;
  String? sId;

  Images({this.url, this.altText, this.isPrimary, this.order, this.sId});

  Images.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    altText = json['altText'];
    isPrimary = json['isPrimary'];
    order = json['order'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['altText'] = this.altText;
    data['isPrimary'] = this.isPrimary;
    data['order'] = this.order;
    data['_id'] = this.sId;
    return data;
  }
}

class Inventory {
  num? stockQuantity;
  bool? inStock;
  num? minOrderQuantity;
  num? maxOrderQuantity;

  Inventory({this.stockQuantity, this.inStock, this.minOrderQuantity, this.maxOrderQuantity});

  Inventory.fromJson(Map<String, dynamic> json) {
    stockQuantity = json['stockQuantity'];
    inStock = json['inStock'];
    minOrderQuantity = json['minOrderQuantity'];
    maxOrderQuantity = json['maxOrderQuantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stockQuantity'] = this.stockQuantity;
    data['inStock'] = this.inStock;
    data['minOrderQuantity'] = this.minOrderQuantity;
    data['maxOrderQuantity'] = this.maxOrderQuantity;
    return data;
  }
}

class RatingsAndReviews {
  num? averageRating;
  num? totalRatings;

  RatingsAndReviews({this.averageRating, this.totalRatings});

  RatingsAndReviews.fromJson(Map<String, dynamic> json) {
    averageRating = json['averageRating'];
    totalRatings = json['totalRatings'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['averageRating'] = this.averageRating;
    data['totalRatings'] = this.totalRatings;
    return data;
  }
}

class ShippingAndLogistics {
  num? weight;
  String? weightUnit;

  ShippingAndLogistics({this.weight, this.weightUnit});

  ShippingAndLogistics.fromJson(Map<String, dynamic> json) {
    weight = json['weight'];
    weightUnit = json['weightUnit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weight'] = this.weight;
    data['weightUnit'] = this.weightUnit;
    return data;
  }
}

class Status {
  bool? isNew;
  bool? isOnSale;

  Status({this.isNew, this.isOnSale});

  Status.fromJson(Map<String, dynamic> json) {
    isNew = json['isNew'];
    isOnSale = json['isOnSale'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isNew'] = this.isNew;
    data['isOnSale'] = this.isOnSale;
    return data;
  }
}
