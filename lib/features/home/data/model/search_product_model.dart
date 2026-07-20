class SearchProductModel {
  final Pagination pagination;
  final List<ServiceItem> services;

  SearchProductModel({
    required this.pagination,
    required this.services,
  });

  factory SearchProductModel.fromJson(Map<String, dynamic> json) {
    return SearchProductModel(
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
      services: (json['services'] as List<dynamic>? ?? [])
          .map((e) => ServiceItem.fromJson(e))
          .toList(),
    );
  }
}

class Pagination {
  final int page;
  final int limit;
  final int total;
  final int pages;

  Pagination({
    required this.page,
    required this.limit,
    required this.total,
    required this.pages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: json['page'] ?? 0,
      limit: json['limit'] ?? 0,
      total: json['total'] ?? 0,
      pages: json['pages'] ?? 0,
    );
  }
}

class ServiceItem {
  final int id;
  final String name;
  final String productProvider;
  final String serviceProviderIcon;
  final String city;
  final String serviceLocation;
  final String pricingType;
  final String instructorGender;
  final String childGender;
  final String age;
  final String language;
  final int serviceHourDuration;
  final int numberOfClass;
  final int bookings;
  final List<String> tags;
  final double price;
  final double regularPrice;
  final dynamic offer;
  final double ratingAvg;
  final String imageUrl;
  final String distance;
  final int sequence;

  bool? isFavorite; // ✅ ADDED

  ServiceItem({
    required this.id,
    required this.name,
    required this.productProvider,
    required this.serviceProviderIcon,
    required this.city,
    required this.serviceLocation,
    required this.pricingType,
    required this.instructorGender,
    required this.childGender,
    required this.age,
    required this.language,
    required this.serviceHourDuration,
    required this.numberOfClass,
    required this.bookings,
    required this.tags,
    required this.price,
    required this.regularPrice,
    required this.offer,
    required this.ratingAvg,
    required this.imageUrl,
    required this.distance,
    required this.sequence,
    this.isFavorite, // ✅ ADDED
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      productProvider: json['product_provider'] ?? "",
      serviceProviderIcon: json['service_provider_icon'] ?? "",
      city: json['city'] ?? "",
      serviceLocation: json['service_location'] ?? "",
      pricingType: json['pricing_type'] ?? "",
      instructorGender: json['instructor_gender'] ?? "",
      childGender: json['child_gender'] ?? "",
      age: json['age'] ?? "",
      language: json['language'] ?? "",
      serviceHourDuration: json['service_hour_duration'] ?? 0,
      numberOfClass: json['number_of_class'] ?? 0,
      bookings: json['bookings'] ?? 0,
      tags: (json['tags'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      price: (json['price'] ?? 0).toDouble(),
      regularPrice: (json['regular_price'] ?? 0).toDouble(),
      offer: json['offer'],
      ratingAvg: (json['rating_avg'] ?? 0).toDouble(),
      imageUrl: json['image_url'] ?? "",
      distance: json['distance'] ?? "",
      sequence: json['sequence'] ?? 0,
      isFavorite: json['is_favorite'], // ✅ ADDED
    );
  }
}
