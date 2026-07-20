import 'dart:convert';

class RedeemModel {
  int? id;
  Activity? activity;
  List<SchedulesTimeSlot>? schedulesTimeSlots;
  String? senderName;
  String? recipientName;
  String? message;
  String? token;

  RedeemModel({
    this.id,
    this.activity,
    this.schedulesTimeSlots,
    this.senderName,
    this.recipientName,
    this.message,
    this.token,
  });

  factory RedeemModel.fromRawJson(String str) => RedeemModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RedeemModel.fromJson(Map<String, dynamic> json) => RedeemModel(
    id: json["id"],
    activity: json["activity"] == null ? null : Activity.fromJson(json["activity"]),
    schedulesTimeSlots: json["schedules_time_slots"] == null ? [] : List<SchedulesTimeSlot>.from(json["schedules_time_slots"]!.map((x) => SchedulesTimeSlot.fromJson(x))),
    senderName: json["sender_name"],
    recipientName: json["recipient_name"],
    message: json["message"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "activity": activity?.toJson(),
    "schedules_time_slots": schedulesTimeSlots == null ? [] : List<dynamic>.from(schedulesTimeSlots!.map((x) => x.toJson())),
    "sender_name": senderName,
    "recipient_name": recipientName,
    "message": message,
    "token": token,
  };
}

class Activity {
  int? id;
  String? name;
  String? productProvider;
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
  double? ratingAvg;
  String? imageUrl;

  Activity({
    this.id,
    this.name,
    this.productProvider,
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
    this.ratingAvg,
    this.imageUrl,
  });

  factory Activity.fromRawJson(String str) => Activity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    name: json["name"],
    productProvider: json["product_provider"],
    serviceProviderIcon: json["service_provider_icon"],
    city: json["city"],
    pricingType: json["pricing_type"],
    instructorGender: json["instructor_gender"],
    childGender: json["child_gender"],
    age: json["age"],
    language: json["language"],
    serviceHourDuration: json["service_hour_duration"],
    serviceLocation: json["service_location"],
    tags: json["tags"] == null ? [] : List<String>.from(json["tags"]!.map((x) => x)),
    price: json["price"],
    regularPrice: json["regular_price"],
    ratingAvg: json["rating_avg"],
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "product_provider": productProvider,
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
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
  };
}

class SchedulesTimeSlot {
  int? id;
  String? scheduleDisplayName;
  List<TimeSlot>? timeSlots;

  SchedulesTimeSlot({
    this.id,
    this.scheduleDisplayName,
    this.timeSlots,
  });

  factory SchedulesTimeSlot.fromRawJson(String str) => SchedulesTimeSlot.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SchedulesTimeSlot.fromJson(Map<String, dynamic> json) => SchedulesTimeSlot(
    id: json["id"],
    scheduleDisplayName: json["schedule_display_name"],
    timeSlots: json["time_slots"] == null ? [] : List<TimeSlot>.from(json["time_slots"]!.map((x) => TimeSlot.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "schedule_display_name": scheduleDisplayName,
    "time_slots": timeSlots == null ? [] : List<dynamic>.from(timeSlots!.map((x) => x.toJson())),
  };
}

class TimeSlot {
  int? id;
  String? name;

  TimeSlot({
    this.id,
    this.name,
  });

  factory TimeSlot.fromRawJson(String str) => TimeSlot.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TimeSlot.fromJson(Map<String, dynamic> json) => TimeSlot(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}
