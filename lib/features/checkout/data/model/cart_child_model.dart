import 'dart:convert';

class CartChildsModel {
  bool? status;
  String? message;
  int? childCount;
  List<Child>? children;

  CartChildsModel({
    this.status,
    this.message,
    this.childCount,
    this.children,
  });

  factory CartChildsModel.fromRawJson(String str) => CartChildsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartChildsModel.fromJson(Map<String, dynamic> json) => CartChildsModel(
    status: json["status"],
    message: json["message"],
    childCount: json["child_count"],
    children: json["children"] == null ? [] : List<Child>.from(json["children"]!.map((x) => Child.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "child_count": childCount,
    "children": children == null ? [] : List<dynamic>.from(children!.map((x) => x.toJson())),
  };
}

class Child {
  int? id;
  String? name;
  String? image;

  Child({
    this.id,
    this.name,
    this.image,
  });

  factory Child.fromRawJson(String str) => Child.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Child.fromJson(Map<String, dynamic> json) => Child(
    id: json["id"],
    name: json["name"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
  };
}
