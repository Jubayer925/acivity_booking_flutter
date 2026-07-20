import 'dart:convert';

/// ================= SERVICE DETAILS MODEL =================
class ServiceDetailsModel {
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
  int? serviceHourDuration;
  int? numberOfClass;
  int? bookings;
  List<String>? tags;
  double? price;
  double? regularPrice;
  String? offer;
  bool? isFavorite; // ✅ ADDED
  double? ratingAvg;
  String? imageUrl;
  int? sequence;
  String? scheduleType;
  String? parentalInvolvement;
  String? acceptsSpecialNeeds;
  String? instructions;
  String? description;
  Category? category;
  List<String>? imageUrls;
  int? splitInto;
  double? splitAmount;
  String? learnMoreUrl;
  String? viewOnMap;
  String? contactUs;
  List<ScheduleTimeSlot>? schedulesTimeSlots;
  List<SimilarActivity>? similarActivities;

  ServiceDetailsModel({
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
    this.scheduleType,
    this.parentalInvolvement,
    this.acceptsSpecialNeeds,
    this.instructions,
    this.description,
    this.category,
    this.imageUrls,
    this.splitInto,
    this.splitAmount,
    this.learnMoreUrl,
    this.viewOnMap,
    this.contactUs,
    this.schedulesTimeSlots,
    this.similarActivities,
  });

  factory ServiceDetailsModel.fromRawJson(String str) =>
      ServiceDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ServiceDetailsModel.fromJson(Map<String, dynamic> json) {
    String? parseInstructions(dynamic value) {
      if (value == null) return null;
      if (value is String) return value;
      if (value is bool) {
        return value
            ? "Please follow general instructions"
            : "No special instructions";
      }
      return value.toString();
    }

    List<String>? parseTags(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value.whereType<String>().toList();
      }
      return [];
    }

    List<String>? parseImageUrls(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value.whereType<String>().toList();
      }
      return [];
    }

    String? parseServiceLocation(dynamic value) {
      if (value == null || value.toString().isEmpty) {
        return "Check with provider";
      }
      return value.toString();
    }

    return ServiceDetailsModel(
      id: json["id"],
      name: json["name"]?.toString(),
      productProvider: json["product_provider"]?.toString(),
      serviceProviderIcon: json["service_provider_icon"]?.toString(),
      city: json["city"]?.toString(),
      serviceLocation: parseServiceLocation(json["service_location"]),
      pricingType: json["pricing_type"]?.toString(),
      instructorGender: json["instructor_gender"]?.toString(),
      childGender: json["child_gender"]?.toString(),
      age: json["age"]?.toString(),
      language: json["language"]?.toString(),
      serviceHourDuration: json["service_hour_duration"] is int
          ? json["service_hour_duration"]
          : (json["service_hour_duration"] is num
          ? (json["service_hour_duration"] as num).toInt()
          : 0),
      numberOfClass: json["number_of_class"] is int
          ? json["number_of_class"]
          : (json["number_of_class"] is num
          ? (json["number_of_class"] as num).toInt()
          : 0),
      bookings: json["bookings"] is int
          ? json["bookings"]
          : (json["bookings"] is num
          ? (json["bookings"] as num).toInt()
          : 0),
      tags: parseTags(json["tags"]),
      price: json["price"] is double
          ? json["price"]
          : (json["price"] is num
          ? (json["price"] as num).toDouble()
          : 0.0),
      regularPrice: json["regular_price"] is double
          ? json["regular_price"]
          : (json["regular_price"] is num
          ? (json["regular_price"] as num).toDouble()
          : 0.0),
      offer: json["offer"]?.toString(),
      isFavorite: json["is_favorite"], // ✅ ADDED
      ratingAvg: json["rating_avg"] is double
          ? json["rating_avg"]
          : (json["rating_avg"] is num
          ? (json["rating_avg"] as num).toDouble()
          : 0.0),
      imageUrl: json["image_url"]?.toString(),
      sequence: json["sequence"] is int
          ? json["sequence"]
          : (json["sequence"] is num
          ? (json["sequence"] as num).toInt()
          : 0),
      scheduleType: json["schedule_type"]?.toString() ?? "fixed",
      parentalInvolvement: json["parental_involvement"]?.toString(),
      acceptsSpecialNeeds: json["accepts_special_needs"]?.toString(),
      instructions: parseInstructions(json["instructions"]),
      description: json["description"]?.toString(),
      category: json["category"] != null
          ? Category.fromJson(json["category"])
          : null,
      imageUrls: parseImageUrls(json["image_urls"]),
      splitInto: json["split_into"] is int
          ? json["split_into"]
          : (json["split_into"] is num
          ? (json["split_into"] as num).toInt()
          : 0),
      splitAmount: json["split_amount"] is double
          ? json["split_amount"]
          : (json["split_amount"] is num
          ? (json["split_amount"] as num).toDouble()
          : 0.0),
      learnMoreUrl: json["learn_more_url"]?.toString(),
      viewOnMap: json["view_on_map"]?.toString(),
      contactUs: json["contact_us"]?.toString(),
      schedulesTimeSlots: json["schedules_time_slots"] is List
          ? List<ScheduleTimeSlot>.from(json["schedules_time_slots"]
          .map((x) => ScheduleTimeSlot.fromJson(x)))
          : [],
      similarActivities: json["similar_activities"] is List
          ? List<SimilarActivity>.from(json["similar_activities"]
          .map((x) => SimilarActivity.fromJson(x)))
          : [],
    );
  }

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
    "is_favorite": isFavorite, // ✅ ADDED
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
    "schedule_type": scheduleType,
    "parental_involvement": parentalInvolvement,
    "accepts_special_needs": acceptsSpecialNeeds,
    "instructions": instructions,
    "description": description,
    "category": category?.toJson(),
    "image_urls":
    imageUrls == null ? [] : List<dynamic>.from(imageUrls!.map((x) => x)),
    "split_into": splitInto,
    "split_amount": splitAmount,
    "learn_more_url": learnMoreUrl,
    "view_on_map": viewOnMap,
    "contact_us": contactUs,
    "schedules_time_slots": schedulesTimeSlots == null
        ? []
        : List<dynamic>.from(
        schedulesTimeSlots!.map((x) => x.toJson())),
    "similar_activities": similarActivities == null
        ? []
        : List<dynamic>.from(
        similarActivities!.map((x) => x.toJson())),
  };

  // Helper methods for UI (unchanged)
  bool get hasValidSchedules {
    if (schedulesTimeSlots == null || schedulesTimeSlots!.isEmpty) return false;
    return schedulesTimeSlots!
        .any((slot) => slot.timeSlots != null && slot.timeSlots!.isNotEmpty);
  }

  bool get isFlexibleSchedule {
    return scheduleType == "flexible" || !hasValidSchedules;
  }

  String get displayDuration {
    if (serviceHourDuration == null || serviceHourDuration == 0) {
      return "Flexible";
    }
    if (serviceHourDuration == 1) {
      return "1 hour";
    }
    return "$serviceHourDuration hours";
  }

  String get displayInstruction {
    if (instructions == null || instructions!.isEmpty) {
      return "No special instructions";
    }
    return instructions!;
  }

  String get displayServiceLocation {
    if (serviceLocation == null || serviceLocation!.isEmpty) {
      return "Check with provider";
    }
    return serviceLocation!;
  }
}

/// ================= CATEGORY =================
class Category {
  int? id;
  String? name;

  Category({
    this.id,
    this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"]?.toString(),
  );

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

/// ================= SIMILAR ACTIVITY =================
class SimilarActivity {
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
  int? serviceHourDuration;
  int? numberOfClass;
  int? bookings;
  List<String>? tags;
  double? price;
  double? regularPrice;
  String? offer;
  bool? isFavorite; // ✅ ADDED
  double? ratingAvg;
  String? imageUrl;
  int? sequence;

  SimilarActivity({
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

  factory SimilarActivity.fromJson(Map<String, dynamic> json) {
    List<String>? parseTags(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value.whereType<String>().toList();
      }
      return [];
    }

    return SimilarActivity(
      id: json["id"],
      name: json["name"]?.toString(),
      productProvider: json["product_provider"]?.toString(),
      serviceProviderIcon: json["service_provider_icon"]?.toString(),
      city: json["city"]?.toString(),
      serviceLocation: json["service_location"]?.toString(),
      pricingType: json["pricing_type"]?.toString(),
      instructorGender: json["instructor_gender"]?.toString(),
      childGender: json["child_gender"]?.toString(),
      age: json["age"]?.toString(),
      language: json["language"]?.toString(),
      serviceHourDuration: json["service_hour_duration"] is int
          ? json["service_hour_duration"]
          : (json["service_hour_duration"] is num
          ? (json["service_hour_duration"] as num).toInt()
          : 0),
      numberOfClass: json["number_of_class"] is int
          ? json["number_of_class"]
          : (json["number_of_class"] is num
          ? (json["number_of_class"] as num).toInt()
          : 0),
      bookings: json["bookings"] is int
          ? json["bookings"]
          : (json["bookings"] is num
          ? (json["bookings"] as num).toInt()
          : 0),
      tags: parseTags(json["tags"]),
      price: json["price"] is double
          ? json["price"]
          : (json["price"] is num
          ? (json["price"] as num).toDouble()
          : 0.0),
      regularPrice: json["regular_price"] is double
          ? json["regular_price"]
          : (json["regular_price"] is num
          ? (json["regular_price"] as num).toDouble()
          : 0.0),
      offer: json["offer"]?.toString(),
      isFavorite: json["is_favorite"], // ✅ ADDED
      ratingAvg: json["rating_avg"] is double
          ? json["rating_avg"]
          : (json["rating_avg"] is num
          ? (json["rating_avg"] as num).toDouble()
          : 0.0),
      imageUrl: json["image_url"]?.toString(),
      sequence: json["sequence"] is int
          ? json["sequence"]
          : (json["sequence"] is num
          ? (json["sequence"] as num).toInt()
          : 0),
    );
  }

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
    "is_favorite": isFavorite, // ✅ ADDED
    "rating_avg": ratingAvg,
    "image_url": imageUrl,
    "sequence": sequence,
  };
}

/// ================= SCHEDULE TIME SLOT =================
class ScheduleTimeSlot {
  int? id;
  String? scheduleDisplayName;
  List<TimeSlot>? timeSlots;

  ScheduleTimeSlot({
    this.id,
    this.scheduleDisplayName,
    this.timeSlots,
  });

  factory ScheduleTimeSlot.fromJson(Map<String, dynamic> json) =>
      ScheduleTimeSlot(
        id: json["id"],
        scheduleDisplayName:
        json["schedule_display_name"]?.toString(),
        timeSlots: json["time_slots"] is List
            ? List<TimeSlot>.from(
            json["time_slots"].map((x) => TimeSlot.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "schedule_display_name": scheduleDisplayName,
    "time_slots": timeSlots == null
        ? []
        : List<dynamic>.from(timeSlots!.map((x) => x.toJson())),
  };

  bool get hasTimeSlots =>
      timeSlots != null && timeSlots!.isNotEmpty;
}

/// ================= TIME SLOT =================
class TimeSlot {
  int? id;
  String? name;

  TimeSlot({
    this.id,
    this.name,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) => TimeSlot(
    id: json["id"],
    name: json["name"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}
