import 'package:drHeals/data/models/productDetails.model.dart';

class ProductModel {
  ProductModel({String? status, String? message, Data? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  ProductModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  Data? _data;

  String? get status => _status;
  String? get message => _message;
  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

class Data {
  Data({List<ProductData>? products, Pagination? pagination}) {
    _products = products;
    _pagination = pagination;
  }

  Data.fromJson(dynamic json) {
    if (json['products'] != null) {
      _products = [];
      json['products'].forEach((v) {
        _products?.add(ProductData.fromJson(v));
      });
    }
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  List<ProductData>? _products;
  Pagination? _pagination;

  List<ProductData>? get products => _products;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_products != null) {
      map['products'] = _products?.map((v) => v.toJson()).toList();
    }
    if (_pagination != null) {
      map['pagination'] = _pagination?.toJson();
    }
    return map;
  }
}

class Pagination {
  Pagination({num? total, num? page, num? limit, num? pages}) {
    _total = total;
    _page = page;
    _limit = limit;
    _pages = pages;
  }

  Pagination.fromJson(dynamic json) {
    _total = json['total'];
    _page = json['page'];
    _limit = json['limit'];
    _pages = json['pages'];
  }
  num? _total;
  num? _page;
  num? _limit;
  num? _pages;

  num? get total => _total;
  num? get page => _page;
  num? get limit => _limit;
  num? get pages => _pages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = _total;
    map['page'] = _page;
    map['limit'] = _limit;
    map['pages'] = _pages;
    return map;
  }
}

class ProductData {
  ProductData({
    String? id,
    List<String>? categoryIds,
    Descriptions? descriptions,
    String? brandName,
    PricingAndOffers? pricingAndOffers,
    ImagesAndMedia? imagesAndMedia,
    Inventory? inventory,
    bool? hasVariants,
    Variants? variants,
    RatingsAndReviews? ratingsAndReviews,
    Status? status,
    SubstituteProduct? substituteProduct,
    DynamicAttributes? dynamicAttributes,
    String? selectedVariantName,
  }) {
    _id = id;
    _categoryIds = categoryIds;
    _descriptions = descriptions;
    _brandName = brandName;
    _pricingAndOffers = pricingAndOffers;
    _imagesAndMedia = imagesAndMedia;
    _inventory = inventory;
    _hasVariants = hasVariants;
    _ratingsAndReviews = ratingsAndReviews;
    _status = status;
    _variants = variants;
    _substituteProduct = substituteProduct;
    _dynamicAttributes = dynamicAttributes;
    _selectedVariantName = selectedVariantName;
  }

  ProductData.fromJson(dynamic json) {
    _id = json['_id'];
    _categoryIds = json['categoryIds'] != null ? List<String>.from(json['categoryIds']) : null;
    _brandName = json['brandName'];
    _descriptions = json['descriptions'] != null ? Descriptions.fromJson(json['descriptions']) : null;
    _pricingAndOffers = json['pricingAndOffers'] != null ? PricingAndOffers.fromJson(json['pricingAndOffers']) : null;
    _imagesAndMedia = json['imagesAndMedia'] != null ? ImagesAndMedia.fromJson(json['imagesAndMedia']) : null;
    _inventory = json['inventory'] != null ? Inventory.fromJson(json['inventory']) : null;
    _hasVariants = json['hasVariants'];
    _variants = json['variants'] != null ? Variants.fromJson(json['variants']) : null;
    _ratingsAndReviews = json['ratingsAndReviews'] != null ? RatingsAndReviews.fromJson(json['ratingsAndReviews']) : null;
    _status = json['status'] != null ? Status.fromJson(json['status']) : null;
    _substituteProduct = json['substituteProduct'] != null ? SubstituteProduct.fromJson(json['substituteProduct']) : null;
    _dynamicAttributes = json['dynamicAttributes'] != null ? DynamicAttributes.fromJson(json['dynamicAttributes']) : null;
    _selectedVariantName = json['selectedVariantName'] ?? null;
  }
  String? _id;
  List<String>? _categoryIds;
  String? _brandName;
  Descriptions? _descriptions;
  PricingAndOffers? _pricingAndOffers;
  ImagesAndMedia? _imagesAndMedia;
  Inventory? _inventory;
  bool? _hasVariants;
  Variants? _variants;
  RatingsAndReviews? _ratingsAndReviews;
  Status? _status;
  SubstituteProduct? _substituteProduct;
  DynamicAttributes? _dynamicAttributes;
  String? _selectedVariantName;

  String? get id => _id;
  List<String>? get categoryIds => _categoryIds;
  String? get brandName => _brandName;
  Descriptions? get descriptions => _descriptions;
  PricingAndOffers? get pricingAndOffers => _pricingAndOffers;
  ImagesAndMedia? get imagesAndMedia => _imagesAndMedia;
  Inventory? get inventory => _inventory;
  bool? get hasVariants => _hasVariants;
  Variants? get variants => _variants;
  RatingsAndReviews? get ratingsAndReviews => _ratingsAndReviews;
  Status? get status => _status;
  SubstituteProduct? get substituteProduct => _substituteProduct;
  DynamicAttributes? get dynamicAttributes => _dynamicAttributes;
  String? get selectedVariantName => _selectedVariantName;

  set setDynamicAttributes(DynamicAttributes? value) => _dynamicAttributes = value;
  set setSelectedVariantName(String value) => _selectedVariantName = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['categoryIds'] = _categoryIds;
    map['brandName'] = _brandName;
    if (_descriptions != null) {
      map['descriptions'] = _descriptions?.toJson();
    }
    if (_pricingAndOffers != null) {
      map['pricingAndOffers'] = _pricingAndOffers?.toJson();
    }
    if (_imagesAndMedia != null) {
      map['imagesAndMedia'] = _imagesAndMedia?.toJson();
    }
    if (_inventory != null) {
      map['inventory'] = _inventory?.toJson();
    }
    map['hasVariants'] = _hasVariants;
    if (_variants != null) {
      map['variants'] = _variants?.toJson();
    }
    if (_ratingsAndReviews != null) {
      map['ratingsAndReviews'] = _ratingsAndReviews?.toJson();
    }
    if (_status != null) {
      map['status'] = _status?.toJson();
    }
    if (_substituteProduct != null) {
      map['substituteProduct'] = _substituteProduct?.toJson();
    }
    if (_dynamicAttributes != null) {
      map['dynamicAttributes'] = _dynamicAttributes?.toJson();
    }
    if (_selectedVariantName != null) {
      map['selectedVariantName'] = _selectedVariantName;
    }
    return map;
  }
}

class DynamicAttributes {
  DynamicAttributes({String? isInWishlist, bool? isInCart}) {
    _isInWishlist = isInWishlist;
    _isInCart = isInCart;
  }

  DynamicAttributes.fromJson(dynamic json) {
    _isInWishlist = json['isInWishlist'];
    _isInCart = json['isInCart'];
  }
  String? _isInWishlist;
  bool? _isInCart;

  String? get isInWishlist => _isInWishlist;
  bool? get isInCart => _isInCart;

  set setIsInWishlist(String? value) => _isInWishlist = value;
  set setIsInCart(bool? value) => _isInCart = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isInWishlist'] = _isInWishlist;
    map['isInCart'] = _isInCart;
    return map;
  }
}

class Status {
  Status({bool? isNew, bool? isOnSale}) {
    _isNew = isNew;
    _isOnSale = isOnSale;
  }

  Status.fromJson(dynamic json) {
    _isNew = json['isNew'];
    _isOnSale = json['isOnSale'];
  }
  bool? _isNew;
  bool? _isOnSale;

  bool? get isNew => _isNew;
  bool? get isOnSale => _isOnSale;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isNew'] = _isNew;
    map['isOnSale'] = _isOnSale;
    return map;
  }
}

class RatingsAndReviews {
  RatingsAndReviews({num? averageRating, num? totalRatings}) {
    _averageRating = averageRating;
    _totalRatings = totalRatings;
  }

  RatingsAndReviews.fromJson(dynamic json) {
    _averageRating = json['averageRating'];
    _totalRatings = json['totalRatings'];
  }
  num? _averageRating;
  num? _totalRatings;

  num? get averageRating => _averageRating;
  num? get totalRatings => _totalRatings;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['averageRating'] = _averageRating;
    map['totalRatings'] = _totalRatings;
    return map;
  }
}

class ImagesAndMedia {
  ImagesAndMedia({String? thumbnailImage}) {
    _thumbnailImage = thumbnailImage;
  }

  ImagesAndMedia.fromJson(dynamic json) {
    _thumbnailImage = json['thumbnailImage'];
  }
  String? _thumbnailImage;

  String? get thumbnailImage => _thumbnailImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['thumbnailImage'] = _thumbnailImage;
    return map;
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

//
// class Descriptions {
//   Descriptions? descriptions;
//
//   Descriptions({this.descriptions});
//
//   Descriptions.fromJson(Map<String, dynamic> json) {
//     descriptions = json['descriptions'] != null
//         ? new Descriptions.fromJson(json['descriptions'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.descriptions != null) {
//       data['descriptions'] = this.descriptions!.toJson();
//     }
//     return data;
//   }
// }

class Descriptions {
  String? title;
  bool? isPrescriptionRequired;
  String? description;
  String? manufacturingDetails;
  List<String>? compositions;
  List<String>? highlights;
  String? usage;
  String? safetyAdvice;
  String? packagingDetails;
  String? packSize;
  num? unitsPerPack;
  String? batch;
  String? hsn;
  String? expiryDate;

  Descriptions({
    this.title,
    this.isPrescriptionRequired,
    this.description,
    this.manufacturingDetails,
    this.compositions,
    this.highlights,
    this.usage,
    this.safetyAdvice,
    this.packagingDetails,
    this.packSize,
    this.unitsPerPack,
    this.batch,
    this.hsn,
    this.expiryDate,
  });

  Descriptions.fromJson(Map<String, dynamic> json) {
    title = json['name'];
    isPrescriptionRequired = json['isPrescriptionRequired'];
    description = json['description'];
    manufacturingDetails = json['manufacturingDetails'];
    compositions = json['compositions'] != null ? List<String>.from(json['compositions']) : null;
    highlights = json['highlights'] != null ? List<String>.from(json['highlights']) : null;
    usage = json['usage'];
    safetyAdvice = json['safetyAdvice'];
    packagingDetails = json['packagingDetails'];
    packSize = json['packSize'];
    unitsPerPack = json['unitsPerPack'];
    batch = json['batch']?.toString();
    hsn = json['hsn']?.toString();
    expiryDate = json['expiryDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.title;
    data['isPrescriptionRequired'] = this.isPrescriptionRequired;
    data['description'] = this.description;
    data['manufacturingDetails'] = this.manufacturingDetails;
    data['compositions'] = this.compositions;
    data['highlights'] = this.highlights;
    data['usage'] = this.usage;
    data['safetyAdvice'] = this.safetyAdvice;
    data['packagingDetails'] = this.packagingDetails;
    data['packSize'] = this.packSize;
    data['unitsPerPack'] = this.unitsPerPack;
    data['batch'] = this.batch;
    data['hsn'] = this.hsn;
    data['expiryDate'] = this.expiryDate;
    return data;
  }
}

class SubstituteProduct {
  String? sId;
  String? sku;
  List<String>? categoryIds;
  List<String>? substituteIds;
  bool? isSubstitute;
  List<String>? searchKeywords;
  List<String>? tags;
  String? brandName;
  Descriptions? descriptions;
  PricingAndOffers? pricingAndOffers;
  bool? hasVariants;
  Variants? variants;
  ImagesAndMedia? imagesAndMedia;
  Inventory? inventory;
  RatingsAndReviews? ratingsAndReviews;
  ShippingAndLogistics? shippingAndLogistics;
  MetaAndAnalytics? metaAndAnalytics;
  Status? status;
  String? createdBy;
  String? vendorGroupId;
  String? createdAt;
  String? updatedAt;
  String? pID;

  SubstituteProduct({
    this.sId,
    this.sku,
    this.categoryIds,
    this.substituteIds,
    this.isSubstitute,
    this.searchKeywords,
    this.tags,
    this.brandName,
    this.descriptions,
    this.pricingAndOffers,
    this.hasVariants,
    this.variants,
    this.imagesAndMedia,
    this.inventory,
    this.ratingsAndReviews,
    this.shippingAndLogistics,
    this.metaAndAnalytics,
    this.status,
    this.createdBy,
    this.vendorGroupId,
    this.createdAt,
    this.updatedAt,
    this.pID,
  });

  SubstituteProduct.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    sku = json['sku'];

    categoryIds = json['categoryIds'] != null ? List<String>.from(json['categoryIds']) : [];

    substituteIds = json['substituteIds'] != null ? List<String>.from(json['substituteIds']) : [];

    isSubstitute = json['isSubstitute'];

    searchKeywords = json['searchKeywords'] != null ? List<String>.from(json['searchKeywords']) : [];

    tags = json['tags'] != null ? List<String>.from(json['tags']) : [];

    brandName = json['brandName'];

    descriptions = json['descriptions'] != null ? Descriptions.fromJson(json['descriptions']) : null;

    pricingAndOffers = json['pricingAndOffers'] != null ? PricingAndOffers.fromJson(json['pricingAndOffers']) : null;

    hasVariants = json['hasVariants'];

    variants = json['variants'] != null ? Variants.fromJson(json['variants']) : null;

    imagesAndMedia = json['imagesAndMedia'] != null ? ImagesAndMedia.fromJson(json['imagesAndMedia']) : null;

    inventory = json['inventory'] != null ? Inventory.fromJson(json['inventory']) : null;

    ratingsAndReviews = json['ratingsAndReviews'] != null ? RatingsAndReviews.fromJson(json['ratingsAndReviews']) : null;

    shippingAndLogistics = json['shippingAndLogistics'] != null ? ShippingAndLogistics.fromJson(json['shippingAndLogistics']) : null;

    metaAndAnalytics = json['metaAndAnalytics'] != null ? MetaAndAnalytics.fromJson(json['metaAndAnalytics']) : null;

    status = json['status'] != null ? Status.fromJson(json['status']) : null;

    createdBy = json['createdBy'];
    vendorGroupId = json['vendorGroupId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    pID = json['PID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['_id'] = sId;
    data['sku'] = sku;
    data['categoryIds'] = categoryIds;
    data['substituteIds'] = substituteIds;
    data['isSubstitute'] = isSubstitute;
    data['searchKeywords'] = searchKeywords;
    data['tags'] = tags;
    data['brandName'] = brandName;

    if (descriptions != null) {
      data['descriptions'] = descriptions!.toJson();
    }

    if (pricingAndOffers != null) {
      data['pricingAndOffers'] = pricingAndOffers!.toJson();
    }

    data['hasVariants'] = hasVariants;

    if (variants != null) {
      data['variants'] = variants!.toJson();
    }

    if (imagesAndMedia != null) {
      data['imagesAndMedia'] = imagesAndMedia!.toJson();
    }

    if (inventory != null) {
      data['inventory'] = inventory!.toJson();
    }

    if (ratingsAndReviews != null) {
      data['ratingsAndReviews'] = ratingsAndReviews!.toJson();
    }

    if (shippingAndLogistics != null) {
      data['shippingAndLogistics'] = shippingAndLogistics!.toJson();
    }

    if (metaAndAnalytics != null) {
      data['metaAndAnalytics'] = metaAndAnalytics!.toJson();
    }

    if (status != null) {
      data['status'] = status!.toJson();
    }

    data['createdBy'] = createdBy;
    data['vendorGroupId'] = vendorGroupId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['PID'] = pID;

    return data;
  }

  ProductData toProductData() {
    return ProductData(
      id: sId,
      categoryIds: categoryIds,
      brandName: brandName,
      descriptions: descriptions,
      pricingAndOffers: pricingAndOffers,
      imagesAndMedia: imagesAndMedia,
      inventory: inventory,
      hasVariants: hasVariants,
      variants: variants,
      ratingsAndReviews: ratingsAndReviews,
      status: status,
    );
  }
}
