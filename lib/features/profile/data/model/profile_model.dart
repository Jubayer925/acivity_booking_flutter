import 'dart:convert';

class ProfileModel {
  int? id;
  String? name;
  String? email;
  String? phone; // ✅ added
  int? cityId;
  String? image;
  List<Child>? children;

  ProfileModel({
    this.id,
    this.name,
    this.email,
    this.phone, // ✅ added
    this.cityId,
    this.image,
    this.children,
  });

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"], // ✅ added
    cityId: json["city_id"],
    image: json["image"],
    children: json["children"] == null
        ? []
        : List<Child>.from(
        json["children"]!.map((x) => Child.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone, // ✅ added
    "city_id": cityId,
    "image": image,
    "children": children == null
        ? []
        : List<dynamic>.from(children!.map((x) => x.toJson())),
  };
}

class Child {
  int? id;
  String? name;
  int? age;
  String? gender;
  String? image;

  Child({
    this.id,
    this.name,
    this.age,
    this.gender,
    this.image,
  });

  factory Child.fromRawJson(String str) =>
      Child.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Child.fromJson(Map<String, dynamic> json) => Child(
    id: json["id"],
    name: json["name"],
    age: json["age"],
    gender: json["gender"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "age": age,
    "gender": gender,
    "image": image,
  };
}
