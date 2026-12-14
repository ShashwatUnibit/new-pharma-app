import 'package:drHeals/data/models/product.model.dart';

class ProductDetailsModel {
  ProductDetailsModel({String? status, String? message, ProductDetailsData? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  ProductDetailsModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? ProductDetailsData.fromJson(json['data']) : null;
  }
  String? _status;
  String? _message;
  ProductDetailsData? _data;

  String? get status => _status;
  String? get message => _message;
  ProductDetailsData? get data => _data;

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

class ProductDetailsData {
  ProductDetailsData({
    String? id,
    String? sku,
    List<String>? categoryIds,
    List<ProductData>? substituteIds,
    List<String>? searchKeywords,
    List<String>? tags,
    Descriptions? descriptions,
    PricingAndOffers? pricingAndOffers,
    ImagesAndMedia? imagesAndMedia,
    Inventory? inventory,
    bool? hasVariants,
    Variants? variants,
    RatingsAndReviews? ratingsAndReviews,
    ShippingAndLogistics? shippingAndLogistics,
    MetaAndAnalytics? metaAndAnalytics,
    Status? status,
    DynamicAttributes? dynamicAttributes,
    String? brandName,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _sku = sku;
    _categoryIds = categoryIds;
    _substituteIds = substituteIds;
    _searchKeywords = searchKeywords;
    _tags = tags;
    _descriptions = descriptions;
    _pricingAndOffers = pricingAndOffers;
    _imagesAndMedia = imagesAndMedia;
    _inventory = inventory;
    _hasVariants = hasVariants;
    _variants = variants;
    _ratingsAndReviews = ratingsAndReviews;
    _shippingAndLogistics = shippingAndLogistics;
    _metaAndAnalytics = metaAndAnalytics;
    _status = status;
    _dynamicAttributes = dynamicAttributes;
    _brandName = brandName;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  ProductDetailsData.fromJson(dynamic json) {
    _id = json['_id'];
    _sku = json['sku'];
    _categoryIds = json['categoryIds'] != null ? List<String>.from(json['categoryIds']) : [];
    if (json['substituteIds'] != null) {
      _substituteIds = (json['substituteIds'] as List).map((e) => ProductData.fromJson(e)).toList();
    } else {
      _substituteIds = [];
    }
    _searchKeywords = json['searchKeywords'] != null ? List<String>.from(json['searchKeywords']) : [];
    _tags = json['tags'] != null ? List<String>.from(json['tags']) : [];
    _descriptions = json['descriptions'] != null ? Descriptions.fromJson(json['descriptions']) : null;
    _pricingAndOffers = json['pricingAndOffers'] != null ? PricingAndOffers.fromJson(json['pricingAndOffers']) : null;
    _imagesAndMedia = json['imagesAndMedia'] != null ? ImagesAndMedia.fromJson(json['imagesAndMedia']) : null;
    _inventory = json['inventory'] != null ? Inventory.fromJson(json['inventory']) : null;
    _hasVariants = json['hasVariants'];
    _variants = json['variants'] != null ? Variants.fromJson(json['variants']) : null;
    _ratingsAndReviews = json['ratingsAndReviews'] != null ? RatingsAndReviews.fromJson(json['ratingsAndReviews']) : null;
    _shippingAndLogistics = json['shippingAndLogistics'] != null ? ShippingAndLogistics.fromJson(json['shippingAndLogistics']) : null;
    _metaAndAnalytics = json['metaAndAnalytics'] != null ? MetaAndAnalytics.fromJson(json['metaAndAnalytics']) : null;
    _status = json['status'] != null ? Status.fromJson(json['status']) : null;
    _dynamicAttributes = json['dynamicAttributes'] != null ? DynamicAttributes.fromJson(json['dynamicAttributes']) : null;
    _brandName = json['brandName'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }

  String? _id;
  String? _sku;
  List<String>? _categoryIds;
  List<ProductData>? _substituteIds;
  List<String>? _searchKeywords;
  List<String>? _tags;
  Descriptions? _descriptions;
  PricingAndOffers? _pricingAndOffers;
  ImagesAndMedia? _imagesAndMedia;
  Inventory? _inventory;
  bool? _hasVariants;
  Variants? _variants;
  RatingsAndReviews? _ratingsAndReviews;
  ShippingAndLogistics? _shippingAndLogistics;
  MetaAndAnalytics? _metaAndAnalytics;
  Status? _status;
  DynamicAttributes? _dynamicAttributes;
  String? _brandName;
  String? _createdAt;
  String? _updatedAt;

  String? get id => _id;
  String? get sku => _sku;
  List<String>? get categoryIds => _categoryIds;
  List<ProductData>? get substituteIds => _substituteIds;
  List<String>? get searchKeywords => _searchKeywords;
  List<String>? get tags => _tags;
  Descriptions? get descriptions => _descriptions;
  PricingAndOffers? get pricingAndOffers => _pricingAndOffers;
  ImagesAndMedia? get imagesAndMedia => _imagesAndMedia;
  Inventory? get inventory => _inventory;
  bool? get hasVariants => _hasVariants;
  Variants? get variants => _variants;
  RatingsAndReviews? get ratingsAndReviews => _ratingsAndReviews;
  ShippingAndLogistics? get shippingAndLogistics => _shippingAndLogistics;
  MetaAndAnalytics? get metaAndAnalytics => _metaAndAnalytics;
  Status? get status => _status;
  DynamicAttributes? get dynamicAttributes => _dynamicAttributes;
  String? get brandName => _brandName;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  set setDynamicAttributes(DynamicAttributes value) => _dynamicAttributes = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['sku'] = _sku;
    map['categoryIds'] = _categoryIds;
    if (_substituteIds != null) {
      map['substituteIds'] = _substituteIds!.map((e) => e.toJson()).toList();
    }
    map['searchKeywords'] = _searchKeywords;
    map['tags'] = _tags;
    if (_descriptions != null) {
      map['descriptions'] = _descriptions!.toJson();
    }
    if (_pricingAndOffers != null) {
      map['pricingAndOffers'] = _pricingAndOffers!.toJson();
    }
    if (_imagesAndMedia != null) {
      map['imagesAndMedia'] = _imagesAndMedia!.toJson();
    }
    if (_inventory != null) {
      map['inventory'] = _inventory!.toJson();
    }
    map['hasVariants'] = _hasVariants;
    if (_variants != null) {
      map['variants'] = _variants!.toJson();
    }
    if (_ratingsAndReviews != null) {
      map['ratingsAndReviews'] = _ratingsAndReviews!.toJson();
    }
    if (_shippingAndLogistics != null) {
      map['shippingAndLogistics'] = _shippingAndLogistics!.toJson();
    }
    if (_metaAndAnalytics != null) {
      map['metaAndAnalytics'] = _metaAndAnalytics!.toJson();
    }
    if (_status != null) {
      map['status'] = _status!.toJson();
    }
    if (_dynamicAttributes != null) {
      map['dynamicAttributes'] = _dynamicAttributes!.toJson();
    }
    map['brandName'] = _brandName;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}

class Status {
  Status({bool? isActive, bool? isPublished, bool? isNew, bool? isOnSale, String? publishedAt}) {
    _isActive = isActive;
    _isPublished = isPublished;
    _isNew = isNew;
    _isOnSale = isOnSale;
    _publishedAt = publishedAt;
  }

  Status.fromJson(dynamic json) {
    _isActive = json['isActive'];
    _isPublished = json['isPublished'];
    _isNew = json['isNew'];
    _isOnSale = json['isOnSale'];
    _publishedAt = json['publishedAt'];
  }
  bool? _isActive;
  bool? _isPublished;
  bool? _isNew;
  bool? _isOnSale;
  String? _publishedAt;

  bool? get isActive => _isActive;
  bool? get isPublished => _isPublished;
  bool? get isNew => _isNew;
  bool? get isOnSale => _isOnSale;
  String? get publishedAt => _publishedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isActive'] = _isActive;
    map['isPublished'] = _isPublished;
    map['isNew'] = _isNew;
    map['isOnSale'] = _isOnSale;
    map['publishedAt'] = _publishedAt;
    return map;
  }
}

class MetaAndAnalytics {
  MetaAndAnalytics({
    num? views,
    num? conversions,
    num? conversionRate,
    num? addToCartCount,
    num? wishlistCount,
    num? shareCount,
    num? clickThroughRate,
    num? impressions,
    num? seoScore,
    num? pageLoadTime,
    num? bounceRate,
  }) {
    _views = views;
    _conversions = conversions;
    _conversionRate = conversionRate;
    _addToCartCount = addToCartCount;
    _wishlistCount = wishlistCount;
    _shareCount = shareCount;
    _clickThroughRate = clickThroughRate;
    _impressions = impressions;
    _seoScore = seoScore;
    _pageLoadTime = pageLoadTime;
    _bounceRate = bounceRate;
  }

  MetaAndAnalytics.fromJson(dynamic json) {
    _views = json['views'];
    _conversions = json['conversions'];
    _conversionRate = json['conversionRate'];
    _addToCartCount = json['addToCartCount'];
    _wishlistCount = json['wishlistCount'];
    _shareCount = json['shareCount'];
    _clickThroughRate = json['clickThroughRate'];
    _impressions = json['impressions'];
    _seoScore = json['seoScore'];
    _pageLoadTime = json['pageLoadTime'];
    _bounceRate = json['bounceRate'];
  }
  num? _views;
  num? _conversions;
  num? _conversionRate;
  num? _addToCartCount;
  num? _wishlistCount;
  num? _shareCount;
  num? _clickThroughRate;
  num? _impressions;
  num? _seoScore;
  num? _pageLoadTime;
  num? _bounceRate;

  num? get views => _views;
  num? get conversions => _conversions;
  num? get conversionRate => _conversionRate;
  num? get addToCartCount => _addToCartCount;
  num? get wishlistCount => _wishlistCount;
  num? get shareCount => _shareCount;
  num? get clickThroughRate => _clickThroughRate;
  num? get impressions => _impressions;
  num? get seoScore => _seoScore;
  num? get pageLoadTime => _pageLoadTime;
  num? get bounceRate => _bounceRate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['views'] = _views;
    map['conversions'] = _conversions;
    map['conversionRate'] = _conversionRate;
    map['addToCartCount'] = _addToCartCount;
    map['wishlistCount'] = _wishlistCount;
    map['shareCount'] = _shareCount;
    map['clickThroughRate'] = _clickThroughRate;
    map['impressions'] = _impressions;
    map['seoScore'] = _seoScore;
    map['pageLoadTime'] = _pageLoadTime;
    map['bounceRate'] = _bounceRate;
    return map;
  }
}

class ShippingAndLogistics {
  ShippingAndLogistics({
    num? weight,
    String? weightUnit,
    Dimensions? dimensions,
    num? packageWeight,
    num? volumetricWeight,
    List<String>? deliveryOptions,
    bool? codAvailable,
    String? shipsFrom,
    String? returnPolicy,
    String? warranty,
  }) {
    _weight = weight;
    _weightUnit = weightUnit;
    _dimensions = dimensions;
    _packageWeight = packageWeight;
    _volumetricWeight = volumetricWeight;
    _deliveryOptions = deliveryOptions;
    _codAvailable = codAvailable;
    _shipsFrom = shipsFrom;
    _returnPolicy = returnPolicy;
    _warranty = warranty;
  }

  ShippingAndLogistics.fromJson(dynamic json) {
    _weight = json['weight'];
    _weightUnit = json['weightUnit'];
    _dimensions = json['dimensions'] != null ? Dimensions.fromJson(json['dimensions']) : null;
    _packageWeight = json['packageWeight'];
    _volumetricWeight = json['volumetricWeight'];
    _deliveryOptions = json['deliveryOptions'] != null ? json['deliveryOptions'].cast<String>() : [];
    _codAvailable = json['codAvailable'];
    _shipsFrom = json['shipsFrom'];
    _returnPolicy = json['returnPolicy'];
    _warranty = json['warranty'];
  }
  num? _weight;
  String? _weightUnit;
  Dimensions? _dimensions;
  num? _packageWeight;
  num? _volumetricWeight;
  List<String>? _deliveryOptions;
  bool? _codAvailable;
  String? _shipsFrom;
  String? _returnPolicy;
  String? _warranty;

  num? get weight => _weight;
  String? get weightUnit => _weightUnit;
  Dimensions? get dimensions => _dimensions;
  num? get packageWeight => _packageWeight;
  num? get volumetricWeight => _volumetricWeight;
  List<String>? get deliveryOptions => _deliveryOptions;
  bool? get codAvailable => _codAvailable;
  String? get shipsFrom => _shipsFrom;
  String? get returnPolicy => _returnPolicy;
  String? get warranty => _warranty;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['weight'] = _weight;
    map['weightUnit'] = _weightUnit;
    if (_dimensions != null) {
      map['dimensions'] = _dimensions?.toJson();
    }
    map['packageWeight'] = _packageWeight;
    map['volumetricWeight'] = _volumetricWeight;
    map['deliveryOptions'] = _deliveryOptions;
    map['codAvailable'] = _codAvailable;
    map['shipsFrom'] = _shipsFrom;
    map['returnPolicy'] = _returnPolicy;
    map['warranty'] = _warranty;
    return map;
  }
}

class Dimensions {
  Dimensions({num? length, num? width, num? height, String? unit}) {
    _length = length;
    _width = width;
    _height = height;
    _unit = unit;
  }

  Dimensions.fromJson(dynamic json) {
    _length = json['length'];
    _width = json['width'];
    _height = json['height'];
    _unit = json['unit'];
  }
  num? _length;
  num? _width;
  num? _height;
  String? _unit;

  num? get length => _length;
  num? get width => _width;
  num? get height => _height;
  String? get unit => _unit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['length'] = _length;
    map['width'] = _width;
    map['height'] = _height;
    map['unit'] = _unit;
    return map;
  }
}

class RatingsAndReviews {
  RatingsAndReviews({num? averageRating, num? totalRatings, num? totalReviews, RatingDistribution? ratingDistribution, num? verifiedPurchaseReviews, ReviewSummary? reviewSummary}) {
    _averageRating = averageRating;
    _totalRatings = totalRatings;
    _totalReviews = totalReviews;
    _ratingDistribution = ratingDistribution;
    _verifiedPurchaseReviews = verifiedPurchaseReviews;
    _reviewSummary = reviewSummary;
  }

  RatingsAndReviews.fromJson(dynamic json) {
    _averageRating = json['averageRating'];
    _totalRatings = json['totalRatings'];
    _totalReviews = json['totalReviews'];
    _ratingDistribution = json['ratingDistribution'] != null ? RatingDistribution.fromJson(json['ratingDistribution']) : null;
    _verifiedPurchaseReviews = json['verifiedPurchaseReviews'];
    _reviewSummary = json['reviewSummary'] != null ? ReviewSummary.fromJson(json['reviewSummary']) : null;
  }
  num? _averageRating;
  num? _totalRatings;
  num? _totalReviews;
  RatingDistribution? _ratingDistribution;
  num? _verifiedPurchaseReviews;
  ReviewSummary? _reviewSummary;

  num? get averageRating => _averageRating;
  num? get totalRatings => _totalRatings;
  num? get totalReviews => _totalReviews;
  RatingDistribution? get ratingDistribution => _ratingDistribution;
  num? get verifiedPurchaseReviews => _verifiedPurchaseReviews;
  ReviewSummary? get reviewSummary => _reviewSummary;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['averageRating'] = _averageRating;
    map['totalRatings'] = _totalRatings;
    map['totalReviews'] = _totalReviews;
    if (_ratingDistribution != null) {
      map['ratingDistribution'] = _ratingDistribution?.toJson();
    }
    map['verifiedPurchaseReviews'] = _verifiedPurchaseReviews;
    if (_reviewSummary != null) {
      map['reviewSummary'] = _reviewSummary?.toJson();
    }
    return map;
  }
}

class ReviewSummary {
  ReviewSummary({num? positive, num? neutral, num? negative}) {
    _positive = positive;
    _neutral = neutral;
    _negative = negative;
  }

  ReviewSummary.fromJson(dynamic json) {
    _positive = json['positive'];
    _neutral = json['neutral'];
    _negative = json['negative'];
  }
  num? _positive;
  num? _neutral;
  num? _negative;

  num? get positive => _positive;
  num? get neutral => _neutral;
  num? get negative => _negative;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['positive'] = _positive;
    map['neutral'] = _neutral;
    map['negative'] = _negative;
    return map;
  }
}

class Variants {
  Variants({List<VariantAttributes>? variantAttributes, String? defaultVariantId, List<VariantOptions>? variantOptions}) {
    _variantAttributes = variantAttributes;
    _defaultVariantId = defaultVariantId;
    _variantOptions = variantOptions;
  }

  Variants.fromJson(dynamic json) {
    _variantAttributes = json['variantAttributes'] != null ? json['variantAttributes'].map<VariantAttributes>((v) => VariantAttributes.fromJson(v)).toList() : [];
    _defaultVariantId = json['defaultVariantId'];
    if (json['variantOptions'] != null) {
      _variantOptions = [];
      json['variantOptions'].forEach((v) {
        _variantOptions?.add(VariantOptions.fromJson(v));
      });
    }
  }
  List<VariantAttributes>? _variantAttributes;
  String? _defaultVariantId;
  List<VariantOptions>? _variantOptions;

  List<VariantAttributes>? get variantAttributes => _variantAttributes;
  String? get defaultVariantId => _defaultVariantId;
  List<VariantOptions>? get variantOptions => _variantOptions;

  set setDefaultVariantId(String? value) => _defaultVariantId = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['variantAttributes'] = _variantAttributes?.map((v) => v.toJson()).toList();
    map['defaultVariantId'] = _defaultVariantId;
    if (_variantOptions != null) {
      map['variantOptions'] = _variantOptions?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class VariantAttributes {
  VariantAttributes({String? id, String? name, List<String>? values}) {
    _id = id;
    _name = name;
    _values = values;
  }

  VariantAttributes.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _values = json['values'] != null ? json['values'].cast<String>() : [];
  }
  String? _id;
  String? _name;
  List<String>? _values;

  String? get id => _id;
  String? get name => _name;
  List<String>? get values => _values;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['values'] = _values;
    return map;
  }
}

class VariantOptions {
  VariantOptions({String? variantId, Attributes? attributes, num? price, num? discount, num? discountPercentage, num? stockQuantity, List<String>? images, DynamicAttributes? dynamicAttributes}) {
    _variantId = variantId;
    _attributes = attributes;
    _price = price;
    _discount = discount;
    _discountPercentage = discountPercentage;
    _stockQuantity = stockQuantity;
    _images = images;
    _dynamicAttributes = dynamicAttributes;
  }

  VariantOptions.fromJson(dynamic json) {
    _variantId = json['variantId'];
    _attributes = json['attributes'] != null ? Attributes.fromJson(json['attributes']) : null;
    _price = json['price'];
    _discount = json['discount'];
    _discountPercentage = json['discountPercentage'];
    _stockQuantity = json['stockQuantity'];
    _images = json['images'] != null ? json['images'].cast<String>() : [];
    _dynamicAttributes = json['dynamicAttributes'] != null ? DynamicAttributes.fromJson(json['dynamicAttributes']) : null;
  }
  String? _variantId;
  Attributes? _attributes;
  num? _price;
  num? _discount;
  num? _discountPercentage;
  num? _stockQuantity;
  List<String>? _images;
  DynamicAttributes? _dynamicAttributes;

  String? get variantId => _variantId;
  Attributes? get attributes => _attributes;
  num? get price => _price;
  num? get discount => _discount;
  num? get discountPercentage => _discountPercentage;
  num? get stockQuantity => _stockQuantity;
  List<String>? get images => _images;
  DynamicAttributes? get dynamicAttributes => _dynamicAttributes;

  set setDynamicAttributes(DynamicAttributes? value) => _dynamicAttributes = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['variantId'] = _variantId;
    if (_attributes != null) {
      map['attributes'] = _attributes?.toJson();
    }
    map['price'] = _price;
    map['discount'] = _discount;
    map['discountPercentage'] = _discountPercentage;
    map['stockQuantity'] = _stockQuantity;
    map['images'] = _images;
    if (_dynamicAttributes != null) {
      map['dynamicAttributes'] = _dynamicAttributes?.toJson();
    }
    return map;
  }
}

class Attributes {
  Map<String, dynamic>? values;

  Attributes({this.values});

  factory Attributes.fromJson(dynamic json) {
    return Attributes(values: Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return values ?? {};
  }
}

class Inventory {
  Inventory({num? stockQuantity, num? lowStockThreshold, bool? inStock, num? minOrderQuantity, num? maxOrderQuantity}) {
    _stockQuantity = stockQuantity;
    _lowStockThreshold = lowStockThreshold;
    _inStock = inStock;
    _minOrderQuantity = minOrderQuantity;
    _maxOrderQuantity = maxOrderQuantity;
  }

  Inventory.fromJson(dynamic json) {
    _stockQuantity = json['stockQuantity'];
    _lowStockThreshold = json['lowStockThreshold'];
    _inStock = json['inStock'];
    _minOrderQuantity = json['minOrderQuantity'];
    _maxOrderQuantity = json['maxOrderQuantity'];
  }
  num? _stockQuantity;
  num? _lowStockThreshold;
  bool? _inStock;
  num? _minOrderQuantity;
  num? _maxOrderQuantity;

  num? get stockQuantity => _stockQuantity;
  num? get lowStockThreshold => _lowStockThreshold;
  bool? get inStock => _inStock;
  num? get minOrderQuantity => _minOrderQuantity;
  num? get maxOrderQuantity => _maxOrderQuantity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['stockQuantity'] = _stockQuantity;
    map['lowStockThreshold'] = _lowStockThreshold;
    map['inStock'] = _inStock;
    map['minOrderQuantity'] = _minOrderQuantity;
    map['maxOrderQuantity'] = _maxOrderQuantity;
    return map;
  }
}

class ImagesAndMedia {
  String? thumbnailImage;
  List<Images>? images;
  List<Videos>? videos;

  ImagesAndMedia({this.thumbnailImage, this.images, this.videos});

  ImagesAndMedia.fromJson(Map<String, dynamic> json) {
    thumbnailImage = json['thumbnailImage'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
    if (json['videos'] != null) {
      videos = <Videos>[];
      json['videos'].forEach((v) {
        videos!.add(new Videos.fromJson(v));
      });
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
  int? order;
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

class Videos {
  String? url;
  int? duration;
  String? name;
  int? order;
  String? sId;

  Videos({this.url, this.duration, this.name, this.order, this.sId});

  Videos.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    duration = json['duration'];
    name = json['name'];
    order = json['order'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['duration'] = this.duration;
    data['name'] = this.name;
    data['order'] = this.order;
    data['_id'] = this.sId;
    return data;
  }
}

class PricingAndOffers {
  PricingAndOffers({
    num? price,
    String? currency,
    String? currencySymbol,
    num? discount,
    num? discountPercentage,
    num? mrp,
    num? listPrice,
    num? salePrice,
    num? costPrice,
    num? profit,
    num? profitMargin,
    bool? taxIncluded,
    num? taxPercentage,
    num? taxAmount,
    num? finalPrice,
  }) {
    _price = price;
    _currency = currency;
    _currencySymbol = currencySymbol;
    _discount = discount;
    _discountPercentage = discountPercentage;
    _mrp = mrp;
    _listPrice = listPrice;
    _salePrice = salePrice;
    _costPrice = costPrice;
    _profit = profit;
    _profitMargin = profitMargin;
    _taxIncluded = taxIncluded;
    _taxPercentage = taxPercentage;
    _taxAmount = taxAmount;
    _finalPrice = finalPrice;
  }

  PricingAndOffers.fromJson(dynamic json) {
    _price = json['price'];
    _currency = json['currency'];
    _currencySymbol = json['currencySymbol'];
    _discount = json['discount'];
    _discountPercentage = json['discountPercentage'];
    _mrp = json['mrp'];
    _listPrice = json['listPrice'];
    _salePrice = json['salePrice'];
    _costPrice = json['costPrice'];
    _profit = json['profit'];
    _profitMargin = json['profitMargin'];
    _taxIncluded = json['taxIncluded'];
    _taxPercentage = json['taxPercentage'];
    _taxAmount = json['taxAmount'];
    _finalPrice = json['finalPrice'];
  }
  num? _price;
  String? _currency;
  String? _currencySymbol;
  num? _discount;
  num? _discountPercentage;
  num? _mrp;
  num? _listPrice;
  num? _salePrice;
  num? _costPrice;
  num? _profit;
  num? _profitMargin;
  bool? _taxIncluded;
  num? _taxPercentage;
  num? _taxAmount;
  num? _finalPrice;

  num? get price => _price;
  String? get currency => _currency;
  String? get currencySymbol => _currencySymbol;
  num? get discount => _discount;
  num? get discountPercentage => _discountPercentage;
  num? get mrp => _mrp;
  num? get listPrice => _listPrice;
  num? get salePrice => _salePrice;
  num? get costPrice => _costPrice;
  num? get profit => _profit;
  num? get profitMargin => _profitMargin;
  bool? get taxIncluded => _taxIncluded;
  num? get taxPercentage => _taxPercentage;
  num? get taxAmount => _taxAmount;
  num? get finalPrice => _finalPrice;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['price'] = _price;
    map['currency'] = _currency;
    map['currencySymbol'] = _currencySymbol;
    map['discount'] = _discount;
    map['discountPercentage'] = _discountPercentage;
    map['mrp'] = _mrp;
    map['listPrice'] = _listPrice;
    map['salePrice'] = _salePrice;
    map['costPrice'] = _costPrice;
    map['profit'] = _profit;
    map['profitMargin'] = _profitMargin;
    map['taxIncluded'] = _taxIncluded;
    map['taxPercentage'] = _taxPercentage;
    map['taxAmount'] = _taxAmount;
    map['finalPrice'] = _finalPrice;
    return map;
  }
}

class Descriptions {
  String? name;
  bool? isPrescriptionRequired;
  String? description;
  String? manufacturingDetails;
  List<String>? compositions;
  String? usage;
  String? safetyAdvice;
  String? packagingDetails;
  String? packSize;
  String? batch;
  String? hsn;
  String? expiryDate;

  Descriptions({
    this.name,
    this.isPrescriptionRequired,
    this.description,
    this.manufacturingDetails,
    this.compositions,
    this.usage,
    this.safetyAdvice,
    this.packagingDetails,
    this.packSize,
    this.batch,
    this.hsn,
    this.expiryDate,
  });

  Descriptions.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    isPrescriptionRequired = json['isPrescriptionRequired'];
    description = json['description'];
    manufacturingDetails = json['manufacturingDetails'];
    compositions = json['compositions'] != null ? List<String>.from(json['compositions']) : null;
    usage = json['usage'];
    safetyAdvice = json['safetyAdvice'];
    packagingDetails = json['packagingDetails'];
    packSize = json['packSize'];
    batch = json['batch'];
    hsn = json['hsn'];
    expiryDate = json['expiryDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['isPrescriptionRequired'] = isPrescriptionRequired;
    data['description'] = description;
    data['manufacturingDetails'] = manufacturingDetails;
    data['compositions'] = compositions;
    data['usage'] = usage;
    data['safetyAdvice'] = safetyAdvice;
    data['packagingDetails'] = packagingDetails;
    data['packSize'] = packSize;
    data['batch'] = batch;
    data['hsn'] = hsn;
    data['expiryDate'] = expiryDate;
    return data;
  }
}

class RatingDistribution {
  num? i1;
  num? i2;
  num? i3;
  num? i4;
  num? i5;

  RatingDistribution({this.i1, this.i2, this.i3, this.i4, this.i5});

  RatingDistribution.fromJson(Map<String, dynamic> json) {
    i1 = json['1'];
    i2 = json['2'];
    i3 = json['3'];
    i4 = json['4'];
    i5 = json['5'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['1'] = i1;
    data['2'] = i2;
    data['3'] = i3;
    data['4'] = i4;
    data['5'] = i5;
    return data;
  }
}
