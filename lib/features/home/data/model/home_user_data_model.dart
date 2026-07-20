import 'dart:convert';

class HomeUserDataModel {
  bool? status;
  String? message;
  String? user;
  UserCity? userCity;
  int? cartCount;
  double? rewardBalance;

  HomeUserDataModel({
    this.status,
    this.message,
    this.user,
    this.userCity,
    this.cartCount,
    this.rewardBalance,
  });

  factory HomeUserDataModel.fromRawJson(String str) => HomeUserDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomeUserDataModel.fromJson(Map<String, dynamic> json) => HomeUserDataModel(
    status: json["status"],
    message: json["message"],
    user: json["user"],
    userCity: json["user_city"] == null ? null : UserCity.fromJson(json["user_city"]),
    cartCount: json["cart_count"],
    rewardBalance: json["reward_balance"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "user": user,
    "user_city": userCity?.toJson(),
    "cart_count": cartCount,
    "reward_balance": rewardBalance,
  };
}

class UserCity {
  dynamic cityId;
  String? cityName;

  UserCity({
    this.cityId,
    this.cityName,
  });

  factory UserCity.fromRawJson(String str) => UserCity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserCity.fromJson(Map<String, dynamic> json) => UserCity(
    cityId: json["city_id"],
    cityName: json["city_name"],
  );

  Map<String, dynamic> toJson() => {
    "city_id": cityId,
    "city_name": cityName,
  };
}
