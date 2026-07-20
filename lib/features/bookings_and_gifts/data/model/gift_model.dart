import 'dart:convert';

class GiftModel {
  Data? data;

  GiftModel({
    this.data,
  });

  factory GiftModel.fromRawJson(String str) => GiftModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GiftModel.fromJson(Map<String, dynamic> json) => GiftModel(
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
  };
}

class Data {
  List<Booking>? bookings;
  Pagination? pagination;

  Data({
    this.bookings,
    this.pagination,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    bookings: json["bookings"] == null ? [] : List<Booking>.from(json["bookings"]!.map((x) => Booking.fromJson(x))),
    pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "bookings": bookings == null ? [] : List<dynamic>.from(bookings!.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
  };
}

class Booking {
  String? productName;
  String? image;
  String? serviceProvider;
  DateTime? date;
  String? recipientName;
  bool? isRedeemed;

  Booking({
    this.productName,
    this.image,
    this.serviceProvider,
    this.date,
    this.recipientName,
    this.isRedeemed,
  });

  factory Booking.fromRawJson(String str) => Booking.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    productName: json["product_name"],
    image: json["image"],
    serviceProvider: json["service_provider"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    recipientName: json["recipient_name"],
    isRedeemed: json["is_redeemed"],
  );

  Map<String, dynamic> toJson() => {
    "product_name": productName,
    "image": image,
    "service_provider": serviceProvider,
    "date": date?.toIso8601String(),
    "recipient_name": recipientName,
    "is_redeemed": isRedeemed,
  };
}

class Pagination {
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  Pagination({
    this.total,
    this.page,
    this.limit,
    this.totalPages,
  });

  factory Pagination.fromRawJson(String str) => Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    total: json["total"],
    page: json["page"],
    limit: json["limit"],
    totalPages: json["total_pages"],
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "page": page,
    "limit": limit,
    "total_pages": totalPages,
  };
}
