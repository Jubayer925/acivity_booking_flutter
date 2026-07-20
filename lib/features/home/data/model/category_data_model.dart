import 'dart:convert';

/// ================= ROOT =================

CategoryDataModel categoryDataModelFromJson(String str) =>
    CategoryDataModel.fromJson(json.decode(str));

String categoryDataModelToJson(CategoryDataModel data) =>
    json.encode(data.toJson());

class CategoryDataModel {
  Pagination? pagination;
  List<Service> services;

  CategoryDataModel({
    this.pagination,
    required this.services,
  });

  factory CategoryDataModel.fromJson(Map<String, dynamic> json) {
    return CategoryDataModel(
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
      services: json['services'] == null
          ? []
          : List<Service>.from(
        json['services'].map((x) => Service.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'pagination': pagination?.toJson(),
    'services': services.map((x) => x.toJson()).toList(),
  };
}

/// ================= PAGINATION =================

class Pagination {
  int? page;
  int? limit;
  int? total;
  int? pages;

  Pagination({
    this.page,
    this.limit,
    this.total,
    this.pages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      pages: json['pages'],
    );
  }

  Map<String, dynamic> toJson() => {
    'page': page,
    'limit': limit,
    'total': total,
    'pages': pages,
  };
}

/// ================= SERVICE =================

class Service {
  int? id;
  String? name;

  /// added
  String? productProvider;

  String? serviceProvider;
  String? serviceProviderIcon;
  String? city;
  String? pricingType;
  String? instructorGender;
  String? childGender;
  String? age;
  String? language;
  int? serviceHourDuration;
  String? serviceLocation;
  List<String> tags;

  double? price;

  /// added
  double? regularPrice;

  String? displayPrice;
  double? ratingAvg;

  /// added
  String? offer;
  int? numberOfClass;
  int? bookings;
  int? sequence;

  String? imageUrl;

  bool? isFavorite; // ✅ ADDED

  Service({
    this.id,
    this.name,
    this.productProvider,
    this.serviceProvider,
    this.serviceProviderIcon,
    this.city,
    this.pricingType,
    this.instructorGender,
    this.childGender,
    this.age,
    this.language,
    this.serviceHourDuration,
    this.serviceLocation,
    required this.tags,
    this.price,
    this.regularPrice,
    this.displayPrice,
    this.ratingAvg,
    this.offer,
    this.numberOfClass,
    this.bookings,
    this.sequence,
    this.imageUrl,
    this.isFavorite, // ✅ ADDED
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      productProvider: json['product_provider'],
      serviceProvider: json['service_provider'],
      serviceProviderIcon: json['service_provider_icon'],
      city: json['city'],
      pricingType: json['pricing_type'],
      instructorGender: json['instructor_gender'],
      childGender: json['child_gender'],
      age: json['age'],
      language: json['language'],
      serviceHourDuration: json['service_hour_duration'],
      serviceLocation: json['service_location'],
      tags: json['tags'] == null
          ? []
          : List<String>.from(json['tags']),
      price: (json['price'] as num?)?.toDouble(),
      regularPrice: (json['regular_price'] as num?)?.toDouble(),
      displayPrice: json['display_price'],
      ratingAvg: (json['rating_avg'] as num?)?.toDouble(),
      offer: json['offer'],
      numberOfClass: json['number_of_class'],
      bookings: json['bookings'],
      sequence: json['sequence'],
      imageUrl: json['image_url'],
      isFavorite: json['is_favorite'], // ✅ ADDED
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'product_provider': productProvider,
    'service_provider': serviceProvider,
    'service_provider_icon': serviceProviderIcon,
    'city': city,
    'pricing_type': pricingType,
    'instructor_gender': instructorGender,
    'child_gender': childGender,
    'age': age,
    'language': language,
    'service_hour_duration': serviceHourDuration,
    'service_location': serviceLocation,
    'tags': tags,
    'price': price,
    'regular_price': regularPrice,
    'display_price': displayPrice,
    'rating_avg': ratingAvg,
    'offer': offer,
    'number_of_class': numberOfClass,
    'bookings': bookings,
    'sequence': sequence,
    'image_url': imageUrl,
    'is_favorite': isFavorite, // ✅ ADDED
  };
}
