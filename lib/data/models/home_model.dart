class HomeModel {
  final int statusCode;
  final bool success;
  final Pagination pagination;
  final List<Branch> data;
  final String message;

  HomeModel({
    required this.statusCode,
    required this.success,
    required this.pagination,
    required this.data,
    required this.message,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      statusCode: json['status_code'] ?? 0,
      success: json['success'] ?? false,
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
      data: (json['data'] as List? ?? [])
          .map((branch) => Branch.fromJson(branch))
          .toList(),
      message: json['message'] is String
          ? json['message']
          : json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'success': success,
      'pagination': pagination.toJson(),
      'data': data.map((branch) => branch.toJson()).toList(),
      'message': message,
    };
  }
}

class Pagination {
  final int totalBranches;
  final int currentPage;
  final int totalPages;
  final bool hasNextPage;
  final bool hasPrevPage;

  Pagination({
    required this.totalBranches,
    required this.currentPage,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPrevPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalBranches: json['total_branches'] ?? 0,
      currentPage: json['current_page'] ?? 1,
      totalPages: json['total_pages'] ?? 1,
      hasNextPage: json['has_next_page'] ?? false,
      hasPrevPage: json['has_prev_page'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_branches': totalBranches,
      'current_page': currentPage,
      'total_pages': totalPages,
      'has_next_page': hasNextPage,
      'has_prev_page': hasPrevPage,
    };
  }
}

class Branch {
  final int branchId;
  final int vendorId;
  final String vendorName;
  final String branchName;
  final String logoUrl;
  final String coverImageUrl;
  final String phone;
  final double deliveryFee;
  final String avgDeliveryTime;
  final double minOrder;
  final String cityName;
  final String stateName;
  final double rating;
  final int ratingsCount;
  final bool isFreeDelivery;
  final double distance;
  final int inHome;

  Branch({
    required this.branchId,
    required this.vendorId,
    required this.vendorName,
    required this.branchName,
    required this.logoUrl,
    required this.coverImageUrl,
    required this.phone,
    required this.deliveryFee,
    required this.avgDeliveryTime,
    required this.minOrder,
    required this.cityName,
    required this.stateName,
    required this.rating,
    required this.ratingsCount,
    required this.isFreeDelivery,
    required this.distance,
    required this.inHome,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      branchId: json['branch_id'] ?? 0,
      vendorId: json['vendor_id'] ?? 0,
      vendorName: json['vendor_name'] ?? '',
      branchName: json['branch_name'] ?? '',
      logoUrl: json['logo_url'] ?? "",
      coverImageUrl: json['cover_image_url'] ?? "",
      phone: json['phone'] ?? '',
      deliveryFee: (json['delivery_fee'] ?? 0).toDouble(),
      avgDeliveryTime: json['avg_delivery_time'] ?? '',
      minOrder: (json['min_order'] ?? 0).toDouble(),
      cityName: json['city_name'] ?? '',
      stateName: json['state_name'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      ratingsCount: json['ratings_count'] ?? 0,
      isFreeDelivery: json['is_free_delivery'] ?? false,
      distance: (json['distance'] ?? 0).toDouble(),
      inHome: json['in_home'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branch_id': branchId,
      'vendor_id': vendorId,
      'vendor_name': vendorName,
      'branch_name': branchName,
      'logo_url': logoUrl,
      'cover_image_url': coverImageUrl,
      'phone': phone,
      'delivery_fee': deliveryFee,
      'avg_delivery_time': avgDeliveryTime,
      'min_order': minOrder,
      'city_name': cityName,
      'state_name': stateName,
      'rating': rating,
      'ratings_count': ratingsCount,
      'is_free_delivery': isFreeDelivery,
      'distance': distance,
      'in_home': inHome,
    };
  }

  // دالة مساعدة للحصول على التقييم كـ String
  String get ratingText => '$rating ($ratingsCount)';

  // دالة مساعدة للحصول على المسافة كـ String
  String get distanceText => '${distance.toStringAsFixed(2)} KM';

  // دالة مساعدة للحصول على رسوم التوصيل كـ String
  String get deliveryFeeText =>
      isFreeDelivery ? '0.00 EGP' : '$deliveryFee EGP';

  // دالة مساعدة للحصول على الحد الأدنى للطلب كـ String
  String get minOrderText => '$minOrder EGP';
}
