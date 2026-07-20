import 'dart:convert';

ExploreCityModel exploreCityModelFromJson(String str) =>
    ExploreCityModel.fromJson(json.decode(str));

String exploreCityModelToJson(ExploreCityModel data) =>
    json.encode(data.toJson());

class ExploreCityModel {
  bool? status;
  String? message;
  int? cityId;
  Pagination? pagination;
  List<Service>? services;

  ExploreCityModel({
    this.status,
    this.message,
    this.cityId,
    this.pagination,
    this.services,
  });

  factory ExploreCityModel.fromJson(Map<String, dynamic> json) =>
      ExploreCityModel(
        status: json["status"],
        message: json["message"],
        cityId: json["city_id"],
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
        services: json["services"] == null
            ? []
            : List<Service>.from(
            json["services"].map((x) => Service.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "city_id": cityId,
    "pagination": pagination?.toJson(),
    "services": services == null
        ? []
        : List<dynamic>.from(services!.map((x) => x.toJson())),
  };
}

/* ================= PAGINATION ================= */

class Pagination {
  int? page;
  int? limit;
  int? total;
  int? pages;

  Pagination({this.page, this.limit, this.total, this.pages});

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

/* ================= SERVICE ================= */

class Service {
  int? id;
  String? name;
  String? productProvider;
  String? serviceProviderIcon;
  String? city;
  String? serviceLocation;
  String? pricingType;
  String? instructorGender;
  String? childGender;
  String? age;
  String? language;
  double? serviceHourDuration;
  int? numberOfClass;
  int? bookings;
  List<String>? tags;
  double? price;
  double? regularPrice;
  String? offer;
  double? ratingAvg;
  String? imageUrl;
  int? sequence;

  bool? isFavorite; // ✅ ADDED

  Service({
    this.id,
    this.name,
    this.productProvider,
    this.serviceProviderIcon,
    this.city,
    this.serviceLocation,
    this.pricingType,
    this.instructorGender,
    this.childGender,
    this.age,
    this.language,
    this.serviceHourDuration,
    this.numberOfClass,
    this.bookings,
    this.tags,
    this.price,
    this.regularPrice,
    this.offer,
    this.ratingAvg,
    this.imageUrl,
    this.sequence,
    this.isFavorite, // ✅ ADDED
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    name: json["name"],
    productProvider: json["product_provider"],
    serviceProviderIcon: json["service_provider_icon"],
    city: json["city"],
    serviceLocation: json["service_location"],
    pricingType: json["pricing_type"],
    instructorGender: json["instructor_gender"],
    childGender: json["child_gender"],
    age: json["age"],
    language: json["language"],
    // ✅ Safe int -> double conversion
    serviceHourDuration: json["service_hour_duration"] != null
        ? (json["service_hour_duration"] is int
        ? (json["service_hour_duration"] as int).toDouble()
        : json["service_hour_duration"] as double)
        : null,
    numberOfClass: json["number_of_class"],
    bookings: json["bookings"],
    tags: json["tags"] == null
        ? []
        : List<String>.from(json["tags"].map((x) => x)),
    price: json["price"] != null
        ? (json["price"] is int
        ? (json["price"] as int).toDouble()
        : json["price"] as double)
        : null,
    regularPrice: json["regular_price"] != null
        ? (json["regular_price"] is int
        ? (json["regular_price"] as int).toDouble()
        : json["regular_price"] as double)
        : null,
    offer: json["offer"],
    ratingAvg: json["rating_avg"] != null
        ? (json["rating_avg"] is int
        ? (json["rating_avg"] as int).toDouble()
        : json["rating_avg"] as double)
        : null,
    imageUrl: json["image_url"],
    sequence: json["sequence"],
    isFavorite: json["is_favorite"], // ✅ ADDED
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
    "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
    "price": price,
    "regular_price": regularPrice,
    "offer": offer,
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
    "is_favorite": isFavorite, // ✅ ADDED
  };
}
