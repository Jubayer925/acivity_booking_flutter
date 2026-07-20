import 'dart:convert';

class BookingsModel {
  Data? data;

  BookingsModel({
    this.data,
  });

  factory BookingsModel.fromRawJson(String str) => BookingsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BookingsModel.fromJson(Map<String, dynamic> json) => BookingsModel(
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
  int? id;
  int? serviceId;
  String? name;
  String? serviceProvider;
  String? city;
  dynamic timeSlot;
  String? checkIn;
  String? childName;
  String? invoiceUrl;
  String? ticketsUrl;
  String? mapUrl;
  String? image;

  Booking({
    this.id,
    this.serviceId,
    this.name,
    this.serviceProvider,
    this.city,
    this.timeSlot,
    this.checkIn,
    this.childName,
    this.invoiceUrl,
    this.ticketsUrl,
    this.mapUrl,
    this.image,
  });

  factory Booking.fromRawJson(String str) => Booking.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json["id"],
    serviceId: json["service_id"],
    name: json["name"],
    serviceProvider: json["service_provider"],
    city: json["city"],
    timeSlot: json["time_slot"],
    checkIn: json["check_in"],
    childName: json["child_name"],
    invoiceUrl: json["invoice_url"],
    ticketsUrl: json["tickets_url"],
    mapUrl: json["map_url"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "name": name,
    "service_provider": serviceProvider,
    "city": city,
    "time_slot": timeSlot,
    "check_in": checkIn,
    "child_name": childName,
    "invoice_url": invoiceUrl,
    "tickets_url": ticketsUrl,
    "map_url": mapUrl,
    "image": image,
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
