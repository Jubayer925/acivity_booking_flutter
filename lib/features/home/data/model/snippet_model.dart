import 'dart:convert';

class SnippetModel {
  Pagination? pagination;
  List<Service> services;

  SnippetModel({
    this.pagination,
    required this.services,
  });

  factory SnippetModel.fromRawJson(String str) =>
      SnippetModel.fromJson(json.decode(str));

  factory SnippetModel.fromJson(Map<String, dynamic> json) => SnippetModel(
    pagination: json["pagination"] == null
        ? null
        : Pagination.fromJson(json["pagination"]),
    services: json["services"] == null
        ? []
        : List<Service>.from(
        json["services"].map((x) => Service.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "pagination": pagination?.toJson(),
    "services": services.map((x) => x.toJson()).toList(),
  };
}

/* ---------------- Pagination ---------------- */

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

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    page: json["page"],
    limit: json["limit"],
    total: json["total"],
    pages: json["pages"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "limit": limit,
    "total": total,
    "pages": pages,
  };
}

/* ---------------- Service ---------------- */

class Service {
  int? id;
  String name;
  String productProvider;
  String serviceProviderIcon;
  String city;
  String serviceLocation;
  String pricingType;
  String instructorGender;
  String childGender;
  String age;
  String language;
  int serviceHourDuration;
  int numberOfClass;
  int bookings;
  List<String> tags;
  int price;
  int regularPrice;
  String offer;
  bool? isFavorite; // ✅ ADDED
  double ratingAvg;
  String imageUrl;
  int sequence;

  Service({
    this.id,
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
    this.isFavorite, // ✅ ADDED
    required this.ratingAvg,
    required this.imageUrl,
    required this.sequence,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    name: json["name"]?.toString() ?? "",
    productProvider: json["product_provider"]?.toString() ?? "",
    serviceProviderIcon:
    json["service_provider_icon"]?.toString() ?? "",
    city: json["city"]?.toString() ?? "",
    serviceLocation: json["service_location"]?.toString() ?? "",
    pricingType: json["pricing_type"]?.toString() ?? "",
    instructorGender: json["instructor_gender"]?.toString() ?? "",
    childGender: json["child_gender"]?.toString() ?? "",
    age: json["age"]?.toString() ?? "",
    language: json["language"]?.toString() ?? "",
    serviceHourDuration:
    (json["service_hour_duration"] as num?)?.toInt() ?? 0,
    numberOfClass:
    (json["number_of_class"] as num?)?.toInt() ?? 0,
    bookings: (json["bookings"] as num?)?.toInt() ?? 0,
    tags: json["tags"] == null
        ? []
        : List<String>.from(
        json["tags"].map((x) => x.toString())),
    price: (json["price"] as num?)?.toInt() ?? 0,
    regularPrice:
    (json["regular_price"] as num?)?.toInt() ?? 0,
    offer: json["offer"]?.toString() ?? "",
    isFavorite: json["is_favorite"], // ✅ ADDED
    ratingAvg:
    (json["rating_avg"] as num?)?.toDouble() ?? 0.0,
    imageUrl: json["image_url"]?.toString() ?? "",
    sequence: (json["sequence"] as num?)?.toInt() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "product_provider": productProvider,
    "service_provider_icon": serviceProviderIcon,
    "city": city,
    "service_location": serviceLocation,
    "pricing_type": pricingType,
    "instructor_gender": instructorGender,
    "child_gender": childGender,
    "age": age,
    "language": language,
    "service_hour_duration": serviceHourDuration,
    "number_of_class": numberOfClass,
    "bookings": bookings,
    "tags": tags,
    "price": price,
    "regular_price": regularPrice,
    "offer": offer,
    "is_favorite": isFavorite, // ✅ ADDED
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
  };
}
