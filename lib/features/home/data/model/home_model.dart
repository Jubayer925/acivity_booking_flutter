import 'dart:convert';

class HomeModel {
  List<Banner>? banners;
  List<AvailableCity>? categories;
  List<AvailableCity>? serviceProviders;
  List<AvailableCity>? availableCities;
  List<ServiceSnippet>? serviceSnippets;

  HomeModel({
    this.banners,
    this.categories,
    this.serviceProviders,
    this.availableCities,
    this.serviceSnippets,
  });

  factory HomeModel.fromRawJson(String str) =>
      HomeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
    banners: json["banners"] == null
        ? []
        : List<Banner>.from(
        json["banners"]!.map((x) => Banner.fromJson(x))),
    categories: json["categories"] == null
        ? []
        : List<AvailableCity>.from(
        json["categories"]!.map((x) => AvailableCity.fromJson(x))),
    serviceProviders: json["service_providers"] == null
        ? []
        : List<AvailableCity>.from(json["service_providers"]!
        .map((x) => AvailableCity.fromJson(x))),
    availableCities: json["available_cities"] == null
        ? []
        : List<AvailableCity>.from(json["available_cities"]!
        .map((x) => AvailableCity.fromJson(x))),
    serviceSnippets: json["service_snippets"] == null
        ? []
        : List<ServiceSnippet>.from(json["service_snippets"]!
        .map((x) => ServiceSnippet.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "banners": banners == null
        ? []
        : List<dynamic>.from(banners!.map((x) => x.toJson())),
    "categories": categories == null
        ? []
        : List<dynamic>.from(categories!.map((x) => x.toJson())),
    "service_providers": serviceProviders == null
        ? []
        : List<dynamic>.from(serviceProviders!.map((x) => x.toJson())),
    "available_cities": availableCities == null
        ? []
        : List<dynamic>.from(availableCities!.map((x) => x.toJson())),
    "service_snippets": serviceSnippets == null
        ? []
        : List<dynamic>.from(serviceSnippets!.map((x) => x.toJson())),
  };
}

class AvailableCity {
  int? id;
  String? name;
  String? imageUrl;

  AvailableCity({
    this.id,
    this.name,
    this.imageUrl,
  });

  factory AvailableCity.fromRawJson(String str) =>
      AvailableCity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AvailableCity.fromJson(Map<String, dynamic> json) => AvailableCity(
    id: json["id"],
    name: json["name"],
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image_url": imageUrl,
  };
}

class Banner {
  int? id;
  String? title;
  dynamic redirectUrl;
  String? imageUrl;

  Banner({
    this.id,
    this.title,
    this.redirectUrl,
    this.imageUrl,
  });

  factory Banner.fromRawJson(String str) =>
      Banner.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
    id: json["id"],
    title: json["title"],
    redirectUrl: json["redirect_url"],
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "redirect_url": redirectUrl,
    "image_url": imageUrl,
  };
}

class ServiceSnippet {
  int? id;
  String? name;
  List<Product>? products;

  ServiceSnippet({
    this.id,
    this.name,
    this.products,
  });

  factory ServiceSnippet.fromRawJson(String str) =>
      ServiceSnippet.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ServiceSnippet.fromJson(Map<String, dynamic> json) =>
      ServiceSnippet(
        id: json["id"],
        name: json["name"],
        products: json["products"] == null
            ? []
            : List<Product>.from(
            json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "products": products == null
        ? []
        : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class Product {
  int? id;
  String? name;
  String? productProvider;
  String? serviceProviderIcon;
  String? city;
  String? serviceLocation;
  String? pricingType;
  Gender? instructorGender;
  Gender? childGender;
  String? age;
  Language? language;
  int? serviceHourDuration;
  int? numberOfClass;
  int? bookings;
  List<String>? tags;
  dynamic price;
  dynamic regularPrice;
  String? offer;
  bool? isFavorite; // ✅ ADDED
  double? ratingAvg;
  String? imageUrl;
  int? sequence;

  Product({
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
    this.isFavorite, // ✅ ADDED
    this.ratingAvg,
    this.imageUrl,
    this.sequence,
  });

  factory Product.fromRawJson(String str) =>
      Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    productProvider: json["product_provider"],
    serviceProviderIcon: json["service_provider_icon"],
    city: json["city"],
    serviceLocation: json["service_location"],
    pricingType: json["pricing_type"],
    instructorGender: genderValues.map[json["instructor_gender"]],
    childGender: genderValues.map[json["child_gender"]],
    age: json["age"],
    language: languageValues.map[json["language"]],
    serviceHourDuration: json["service_hour_duration"],
    numberOfClass: json["number_of_class"],
    bookings: json["bookings"],
    tags: json["tags"] == null
        ? []
        : List<String>.from(json["tags"]!.map((x) => x)),
    price: json["price"],
    regularPrice: json["regular_price"],
    offer: json["offer"],
    isFavorite: json["is_favorite"], // ✅ ADDED
    ratingAvg: json["rating_avg"]?.toDouble(),
    imageUrl: json["image_url"],
    sequence: json["sequence"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "product_provider": productProvider,
    "service_provider_icon": serviceProviderIcon,
    "city": city,
    "service_location": serviceLocation,
    "pricing_type": pricingType,
    "instructor_gender":
    genderValues.reverse[instructorGender],
    "child_gender": genderValues.reverse[childGender],
    "age": age,
    "language": languageValues.reverse[language],
    "service_hour_duration": serviceHourDuration,
    "number_of_class": numberOfClass,
    "bookings": bookings,
    "tags": tags == null
        ? []
        : List<dynamic>.from(tags!.map((x) => x)),
    "price": price,
    "regular_price": regularPrice,
    "offer": offer,
    "is_favorite": isFavorite, // ✅ ADDED
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
  };
}

enum Gender { ANY, FEMALE, MALE }

final genderValues = EnumValues({
  "Any": Gender.ANY,
  "Female": Gender.FEMALE,
  "Male": Gender.MALE
});

enum Language { ARABIC, ARABIC_ENGLISH, ENGLISH }

final languageValues = EnumValues({
  "Arabic": Language.ARABIC,
  "Arabic & English": Language.ARABIC_ENGLISH,
  "English": Language.ENGLISH
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
