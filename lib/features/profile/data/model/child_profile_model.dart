import 'dart:convert';

class ChildProfileModel {
  int? id; // <-- new field added
  String? name;
  String? gender;
  int? age; // <-- age field
  String? dateOfBirth;
  dynamic image;
  List<Activity>? activities;

  ChildProfileModel({
    this.id, // <-- new field
    this.name,
    this.gender,
    this.age,
    this.dateOfBirth,
    this.image,
    this.activities,
  });

  factory ChildProfileModel.fromRawJson(String str) =>
      ChildProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChildProfileModel.fromJson(Map<String, dynamic> json) =>
      ChildProfileModel(
        id: json["id"], // <-- parse id
        name: json["name"]?.toString(),
        gender: json["gender"]?.toString(),
        age: json["age"] is int
            ? json["age"]
            : json["age"] != null
            ? int.tryParse(json["age"].toString())
            : null,
        dateOfBirth: json["date_of_birth"]?.toString(),
        image: json["image"],
        activities: json["activities"] == null
            ? []
            : List<Activity>.from(
            json["activities"].map((x) => Activity.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "id": id, // <-- add id to JSON
    "name": name,
    "gender": gender,
    "age": age,
    "date_of_birth": dateOfBirth,
    "image": image,
    "activities": activities == null
        ? []
        : List<dynamic>.from(activities!.map((x) => x.toJson())),
  };
}

class Activity {
  int? id;
  String? name;
  String? serviceProvider;
  String? city;
  String? duration;
  String? timeSlot;
  String? checkIn;
  String? bookingType;

  Activity({
    this.id,
    this.name,
    this.serviceProvider,
    this.city,
    this.duration,
    this.timeSlot,
    this.checkIn,
    this.bookingType,
  });

  factory Activity.fromRawJson(String str) => Activity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    name: json["name"]?.toString(),
    serviceProvider: json["service_provider"]?.toString(),
    city: json["city"]?.toString(),
    duration: json["duration"]?.toString(),
    timeSlot: json["time_slot"]?.toString(),
    checkIn: json["check_in"]?.toString(),
    bookingType: json["booking_type"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "service_provider": serviceProvider,
    "city": city,
    "duration": duration,
    "time_slot": timeSlot,
    "check_in": checkIn,
    "booking_type": bookingType,
  };
}
