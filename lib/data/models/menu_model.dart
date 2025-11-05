class MenuModel {
  int? statusCode;
  bool? success;
  VendorInfo? vendorInfo;
  List<GroupData>? data;
  String? message;

  MenuModel({
    this.statusCode,
    this.success,
    this.vendorInfo,
    this.data,
    this.message,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      statusCode: json['status_code'],
      success: json['success'],
      vendorInfo: json['vendor_info'] != null
          ? VendorInfo.fromJson(json['vendor_info'])
          : null,
      data: json['data'] != null
          ? List<GroupData>.from(json['data'].map((x) => GroupData.fromJson(x)))
          : [],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'success': success,
      'vendor_info': vendorInfo?.toJson(),
      'data': data?.map((x) => x.toJson()).toList(),
      'message': message,
    };
  }
}

class VendorInfo {
  int? vendorId;
  int? branchId;
  String? vendorName;
  String? branchName;
  String? phone;
  String? logoUrl;
  String? coverImageUrl;
  String? avgDeliveryTime;
  int? minOrder;
  int? deliveryFee;

  VendorInfo({
    this.vendorId,
    this.branchId,
    this.vendorName,
    this.branchName,
    this.phone,
    this.logoUrl,
    this.coverImageUrl,
    this.avgDeliveryTime,
    this.minOrder,
    this.deliveryFee,
  });

  factory VendorInfo.fromJson(Map<String, dynamic> json) {
    return VendorInfo(
      vendorId: json['vendor_id'],
      branchId: json['branch_id'],
      vendorName: json['vendor_name'],
      branchName: json['branch_name'],
      phone: json['phone'],
      logoUrl: json['logo_url'],
      coverImageUrl: json['cover_image_url'],
      avgDeliveryTime: json['avg_delivery_time'],
      minOrder: json['min_order'],
      deliveryFee: json['delivery_fee'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vendor_id': vendorId,
      'branch_id': branchId,
      'vendor_name': vendorName,
      'branch_name': branchName,
      'phone': phone,
      'logo_url': logoUrl,
      'cover_image_url': coverImageUrl,
      'avg_delivery_time': avgDeliveryTime,
      'min_order': minOrder,
      'delivery_fee': deliveryFee,
    };
  }
}

class GroupData {
  int? groupId;
  String? groupName;
  List<Product>? products;

  GroupData({this.groupId, this.groupName, this.products});

  factory GroupData.fromJson(Map<String, dynamic> json) {
    return GroupData(
      groupId: json['group_id'],
      groupName: json['group_name'],
      products: json['products'] != null
          ? List<Product>.from(json['products'].map((x) => Product.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group_id': groupId,
      'group_name': groupName,
      'products': products?.map((x) => x.toJson()).toList(),
    };
  }
}

class Product {
  int? productId;
  String? name;
  String? description;
  int? price;
  int? discountPrice;
  int? quantity;
  String? sku;
  int? isFeatured;
  List<ProductImage>? images;

  Product({
    this.productId,
    this.name,
    this.description,
    this.price,
    this.discountPrice,
    this.quantity,
    this.sku,
    this.isFeatured,
    this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['product_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      discountPrice: json['discount_price'],
      quantity: json['quantity'],
      sku: json['sku'],
      isFeatured: json['is_featured'],
      images: json['images'] != null
          ? List<ProductImage>.from(
              json['images'].map((x) => ProductImage.fromJson(x)),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'name': name,
      'description': description,
      'price': price,
      'discount_price': discountPrice,
      'quantity': quantity,
      'sku': sku,
      'is_featured': isFeatured,
      'images': images?.map((x) => x.toJson()).toList(),
    };
  }
}

class ProductImage {
  int? productId;
  String? imageUrl;
  int? isPrimary;
  int? sortOrder;

  ProductImage({this.productId, this.imageUrl, this.isPrimary, this.sortOrder});

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      productId: json['product_id'],
      imageUrl: json['image_url'],
      isPrimary: json['is_primary'],
      sortOrder: json['sort_order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'image_url': imageUrl,
      'is_primary': isPrimary,
      'sort_order': sortOrder,
    };
  }
}
