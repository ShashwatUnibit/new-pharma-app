class OrderModel {
  String? status;
  String? message;
  OrderListData? data;

  OrderModel({this.status, this.message, this.data});

  OrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new OrderListData.fromJson(json['data']) : null;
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

class OrderListData {
  List<OrderData>? orders;
  Pagination? pagination;

  OrderListData({this.orders, this.pagination});

  OrderListData.fromJson(Map<String, dynamic> json) {
    if (json['orders'] != null && json['orders'] is Iterable) {
      orders = (json['orders'] as Iterable).map((v) => OrderData.fromJson(v)).toList();
    }
    pagination = json['pagination'] != null ? new Pagination.fromJson(json['pagination']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.orders != null) {
      data['orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    return data;
  }
}

class OrderData {
  String? sId;
  String? oID;
  List<Products>? products;
  PaymentSummary? paymentSummary;
  String? paymentStatus;
  String? orderStatus;
  String? createdAt;
  List<ProductDetails>? productDetails;
  String? returnOrderStatus;
  String? cancelOrderStatus;

  OrderData({this.sId, this.oID, this.products, this.paymentSummary, this.paymentStatus, this.orderStatus, this.createdAt, this.productDetails, this.returnOrderStatus, this.cancelOrderStatus});

  OrderData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    oID = json['OID'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
    paymentSummary = json['paymentSummary'] != null ? new PaymentSummary.fromJson(json['paymentSummary']) : null;
    paymentStatus = json['paymentStatus'];
    orderStatus = json['orderStatus'];
    createdAt = json['createdAt'];
    returnOrderStatus = json['returnOrderStatus'];
    cancelOrderStatus = json['cancelOrderStatus'];
    if (json['productDetails'] != null) {
      productDetails = <ProductDetails>[];
      json['productDetails'].forEach((v) {
        productDetails!.add(new ProductDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['OID'] = this.oID;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    if (this.paymentSummary != null) {
      data['paymentSummary'] = this.paymentSummary!.toJson();
    }
    data['paymentStatus'] = this.paymentStatus;
    data['orderStatus'] = this.orderStatus;
    data['createdAt'] = this.createdAt;
    data['returnOrderStatus'] = this.returnOrderStatus;
    data['cancelOrderStatus'] = this.cancelOrderStatus;
    if (this.productDetails != null) {
      data['productDetails'] = this.productDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  String? productId;
  num? quantity;
  num? priceAtPurchase;
  num? gstAmount;
  String? sId;

  Products({this.productId, this.quantity, this.priceAtPurchase, this.gstAmount, this.sId});

  Products.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    quantity = json['quantity'];
    priceAtPurchase = json['priceAtPurchase'];
    gstAmount = json['gstAmount'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productId'] = this.productId;
    data['quantity'] = this.quantity;
    data['priceAtPurchase'] = this.priceAtPurchase;
    data['gstAmount'] = this.gstAmount;
    data['_id'] = this.sId;
    return data;
  }
}

class PaymentSummary {
  num? itemTotal;
  num? discountTotal;
  num? taxAndServiceCharge;
  num? cgst;
  num? sgst;
  num? totalGst;
  num? couponDiscount;
  num? cashbackAmount;
  num? shippingFee;
  num? finalTotal;
  num? walletPayment;
  num? paymentGatewayAmount;
  String? paymentMethod;

  PaymentSummary({
    this.itemTotal,
    this.discountTotal,
    this.taxAndServiceCharge,
    this.cgst,
    this.sgst,
    this.totalGst,
    this.couponDiscount,
    this.cashbackAmount,
    this.shippingFee,
    this.finalTotal,
    this.walletPayment,
    this.paymentGatewayAmount,
    this.paymentMethod,
  });

  PaymentSummary.fromJson(Map<String, dynamic> json) {
    itemTotal = json['itemTotal'];
    discountTotal = json['discountTotal'];
    taxAndServiceCharge = json['taxAndServiceCharge'];
    cgst = json['cgst'];
    sgst = json['sgst'];
    totalGst = json['totalGst'];
    couponDiscount = json['couponDiscount'];
    cashbackAmount = json['cashbackAmount'];
    shippingFee = json['shippingFee'];
    finalTotal = json['finalTotal'];
    walletPayment = json['walletPayment'];
    paymentGatewayAmount = json['paymentGatewayAmount'];
    paymentMethod = json['paymentMethod'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['itemTotal'] = this.itemTotal;
    data['discountTotal'] = this.discountTotal;
    data['taxAndServiceCharge'] = this.taxAndServiceCharge;
    data['cgst'] = this.cgst;
    data['sgst'] = this.sgst;
    data['totalGst'] = this.totalGst;
    data['couponDiscount'] = this.couponDiscount;
    data['cashbackAmount'] = this.cashbackAmount;
    data['shippingFee'] = this.shippingFee;
    data['finalTotal'] = this.finalTotal;
    data['walletPayment'] = this.walletPayment;
    data['paymentGatewayAmount'] = this.paymentGatewayAmount;
    data['paymentMethod'] = this.paymentMethod;
    return data;
  }
}

class ProductDetails {
  String? sId;
  List<String>? categoryIds;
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

  ProductDetails({
    this.sId,
    this.categoryIds,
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

  ProductDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryIds = json['categoryIds'] != null ? List<String>.from(json['categoryIds']) : [];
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
  bool? isPrescriptionRequired;

  Descriptions({this.name, this.isPrescriptionRequired});

  Descriptions.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    isPrescriptionRequired = json['isPrescriptionRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['isPrescriptionRequired'] = this.isPrescriptionRequired;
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

  PricingAndOffers({this.price, this.sellingPrice, this.taxablePrice, this.discount, this.discountPercentage, this.gstPercentage, this.cgst, this.sgst, this.currency});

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
    return data;
  }
}

class Variants {
  List<dynamic>? variantAttributes;
  List<dynamic>? variantOptions;

  Variants({this.variantAttributes, this.variantOptions});

  Variants.fromJson(Map<String, dynamic> json) {
    variantAttributes = json['variantAttributes'] ?? [];
    variantOptions = json['variantOptions'] ?? [];
  }

  Map<String, dynamic> toJson() {
    return {'variantAttributes': variantAttributes ?? [], 'variantOptions': variantOptions ?? []};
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

class Pagination {
  num? total;
  num? page;
  num? limit;
  num? pages;

  Pagination({this.total, this.page, this.limit, this.pages});

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
    limit = json['limit'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['pages'] = this.pages;
    return data;
  }
}
