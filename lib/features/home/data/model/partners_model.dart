import 'dart:convert';

class PartnerModel {
  bool? status;
  String? message;

  String? name;
  String? imageUrl;
  String? description;
  int? totalServices;
  int? totalSales;
  int? thisMonthSale;
  List<Service> services;

  PartnerModel({
    this.status,
    this.message,
    this.name,
    this.imageUrl,
    this.description,
    this.totalServices,
    this.totalSales,
    this.thisMonthSale,
    required this.services,
  });

  factory PartnerModel.fromRawJson(String str) =>
      PartnerModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PartnerModel.fromJson(Map<String, dynamic> json) => PartnerModel(
    status: json["status"],
    message: json["message"]?.toString(),
    name: json["name"]?.toString(),
    imageUrl: json["image_url"]?.toString(),
    description: json["description"] == null || json["description"] is bool
        ? null
        : json["description"].toString(),
    totalServices: json["total_services"] ?? 0,
    totalSales: json["total_sales"] ?? 0,
    thisMonthSale: json["this_month_sale"] ?? 0,
    services: (json["services"] as List?)
        ?.map((x) => Service.fromJson(x))
        .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "name": name,
    "image_url": imageUrl,
    "description": description,
    "total_services": totalServices,
    "total_sales": totalSales,
    "this_month_sale": thisMonthSale,
    "services": services.map((x) => x.toJson()).toList(),
  };
}

class Service {
  int? id;
  String? name;
  String? serviceProvider;
  String? serviceProviderIcon;
  String? city;
  String? serviceLocation;
  String? location;
  String? pricingType;
  String? instructorGender;
  String? childGender;
  String? age;
  String? language;
  int? serviceHourDuration;
  int? numberOfClass;
  int? bookings;
  List<String> tags;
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
    this.serviceProvider,
    this.serviceProviderIcon,
    this.city,
    this.serviceLocation,
    this.location,
    this.pricingType,
    this.instructorGender,
    this.childGender,
    this.age,
    this.language,
    this.serviceHourDuration,
    this.numberOfClass,
    this.bookings,
    required this.tags,
    this.price,
    this.regularPrice,
    this.offer,
    this.ratingAvg,
    this.imageUrl,
    this.sequence,
    this.isFavorite, // ✅ ADDED
  });

  factory Service.fromRawJson(String str) =>
      Service.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    name: json["name"]?.toString(),
    serviceProvider: json["product_provider"]?.toString(),
    serviceProviderIcon: json["service_provider_icon"]?.toString(),
    city: json["city"]?.toString(),
    serviceLocation:
    (json["service_location"]?.toString().isEmpty ?? true)
        ? null
        : json["service_location"].toString(),
    location: json["location"]?.toString(),
    pricingType: json["pricing_type"]?.toString(),
    instructorGender: json["instructor_gender"]?.toString(),
    childGender: json["child_gender"]?.toString(),
    age: json["age"]?.toString(),
    language: json["language"]?.toString(),
    serviceHourDuration: json["service_hour_duration"] ?? 0,
    numberOfClass: json["number_of_class"] ?? 0,
    bookings: json["bookings"] ?? 0,
    tags: (json["tags"] as List?)
        ?.map((x) => x.toString())
        .toList() ??
        [],
    price: json["price"] != null
        ? double.tryParse(json["price"].toString())
        : null,
    regularPrice: json["regular_price"] != null
        ? double.tryParse(json["regular_price"].toString())
        : null,
    offer: json["offer"]?.toString(),
    ratingAvg: json["rating_avg"] != null
        ? double.tryParse(json["rating_avg"].toString())
        : null,
    imageUrl: json["image_url"]?.toString(),
    sequence: json["sequence"] ?? 0,
    isFavorite: json["is_favorite"], // ✅ ADDED
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "product_provider": serviceProvider,
    "service_provider_icon": serviceProviderIcon,
    "city": city,
    "service_location": serviceLocation,
    "location": location,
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
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
    "is_favorite": isFavorite, // ✅ ADDED
  };
}
