import 'dart:convert';

class FavouriteModel {
  int? activityCount;
  List<Activity>? activities;

  FavouriteModel({
    this.activityCount,
    this.activities,
  });

  factory FavouriteModel.fromRawJson(String str) =>
      FavouriteModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FavouriteModel.fromJson(Map<String, dynamic> json) => FavouriteModel(
    activityCount: json["activity_count"],
    activities: json["activities"] == null
        ? []
        : List<Activity>.from(
        json["activities"].map((x) => Activity.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "activity_count": activityCount,
    "activities": activities == null
        ? []
        : List<dynamic>.from(activities!.map((x) => x.toJson())),
  };
}

class Activity {
  int? id;
  String? name;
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
  List<String>? tags;
  double? price;
  double? regularPrice;
  String? displayPrice;
  double? ratingAvg;
  String? imageUrl;

  /// ✅ ADDED MISSING FIELDS
  int? bookings;
  String? offer;
  int? numberOfClass;

  /// ✅ NEW FIELD
  bool? isFavourite;

  Activity({
    this.id,
    this.name,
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
    this.tags,
    this.price,
    this.regularPrice,
    this.displayPrice,
    this.ratingAvg,
    this.imageUrl,
    this.bookings,
    this.offer,
    this.numberOfClass,
    this.isFavourite,
  });

  factory Activity.fromRawJson(String str) =>
      Activity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    name: json["name"],
    serviceProvider: json["product_provider"] ?? json["service_provider"],
    serviceProviderIcon: json["service_provider_icon"],
    city: json["city"],
    pricingType: json["pricing_type"],
    instructorGender: json["instructor_gender"],
    childGender: json["child_gender"],
    age: json["age"],
    language: json["language"],
    serviceHourDuration: json["service_hour_duration"],
    serviceLocation: json["service_location"],
    tags: json["tags"] == null
        ? []
        : List<String>.from(json["tags"].map((x) => x)),
    price: json["price"] != null
        ? double.tryParse(json["price"].toString())
        : null,
    regularPrice: json["regular_price"] != null
        ? double.tryParse(json["regular_price"].toString())
        : null,
    displayPrice: json["display_price"],
    ratingAvg: json["rating_avg"] != null
        ? double.tryParse(json["rating_avg"].toString())
        : null,
    imageUrl: json["image_url"],
    bookings: json["bookings"],
    offer: json["offer"],
    numberOfClass: json["number_of_class"],
    isFavourite: json["is_favourite"] ?? false, // ✅ parse new field
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "service_provider": serviceProvider,
    "service_provider_icon": serviceProviderIcon,
    "city": city,
    "pricing_type": pricingType,
    "instructor_gender": instructorGender,
    "child_gender": childGender,
    "age": age,
    "language": language,
    "service_hour_duration": serviceHourDuration,
    "service_location": serviceLocation,
    "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
    "price": price,
    "regular_price": regularPrice,
    "display_price": displayPrice,
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "bookings": bookings,
    "offer": offer,
    "number_of_class": numberOfClass,
    "is_favourite": isFavourite ?? false, // ✅ add new field
  };
}
