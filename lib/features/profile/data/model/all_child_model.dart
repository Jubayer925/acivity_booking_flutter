import 'dart:convert';

class AllChildModel {
  int? id;
  int? childCount;
  List<Child>? children;

  AllChildModel({
    this.id,
    this.childCount,
    this.children,
  });

  factory AllChildModel.fromRawJson(String str) => AllChildModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AllChildModel.fromJson(Map<String, dynamic> json) => AllChildModel(
    id: json["id"],
    childCount: json["child_count"],
    children: json["children"] == null ? [] : List<Child>.from(json["children"]!.map((x) => Child.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "child_count": childCount,
    "children": children == null ? [] : List<dynamic>.from(children!.map((x) => x.toJson())),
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

  factory Child.fromRawJson(String str) => Child.fromJson(json.decode(str));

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
