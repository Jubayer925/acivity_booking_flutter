import 'dart:convert';

class CartModel {
  bool? status;
  String? message;
  int? orderId;
  List<OrderLine>? orderLines;
  AmountDetails? amountDetails;
  Rewards? rewards; // new field

  CartModel({
    this.status,
    this.message,
    this.orderId,
    this.orderLines,
    this.amountDetails,
    this.rewards,
  });

  factory CartModel.fromRawJson(String str) =>
      CartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    status: json["status"],
    message: json["message"]?.toString(),
    orderId: json["order_id"],
    orderLines: json["order_lines"] == null
        ? []
        : List<OrderLine>.from(
        json["order_lines"].map((x) => OrderLine.fromJson(x))),
    amountDetails: json["amount_details"] == null
        ? null
        : AmountDetails.fromJson(json["amount_details"]),
    rewards: json["rewards"] == null
        ? null
        : Rewards.fromJson(json["rewards"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "order_id": orderId,
    "order_lines": orderLines?.map((x) => x.toJson()).toList() ?? [],
    "amount_details": amountDetails?.toJson(),
    "rewards": rewards?.toJson(),
  };
}

/* ================= AMOUNT DETAILS ================= */
class AmountDetails {
  double? subtotalAmount;
  double? totalDiscount;
  double? redeemedAmount;
  double? totalVat;
  double? serviceFees;
  double? totalAmount;

  AmountDetails({
    this.subtotalAmount,
    this.totalDiscount,
    this.redeemedAmount,
    this.totalVat,
    this.serviceFees,
    this.totalAmount,
  });

  factory AmountDetails.fromJson(Map<String, dynamic> json) => AmountDetails(
    subtotalAmount: json["subtotal_amount"]?.toDouble(),
    totalDiscount: json["total_discount"]?.toDouble(),
    redeemedAmount: json["redeemed_amount"]?.toDouble(),
    totalVat: json["total_vat"]?.toDouble(),
    serviceFees: json["service_fees"]?.toDouble(),
    totalAmount: json["total_amount"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "subtotal_amount": subtotalAmount,
    "total_discount": totalDiscount,
    "redeemed_amount": redeemedAmount,
    "total_vat": totalVat,
    "service_fees": serviceFees,
    "total_amount": totalAmount,
  };
}

/* ================= ORDER LINE ================= */
class OrderLine {
  int? lineId;
  String? product;
  String? productProvider;
  String? serviceProviderIcon;
  String? city;
  String? pricingType;
  String? ageGroup;
  String? location;
  int? quantity;
  double? priceUnit;
  List<String>? weekdays;
  List<TaggedChildId>? taggedChildIds;
  String? serviceScheduleId;
  String? timeSlotId;

  OrderLine({
    this.lineId,
    this.product,
    this.productProvider,
    this.serviceProviderIcon,
    this.city,
    this.pricingType,
    this.ageGroup,
    this.location,
    this.quantity,
    this.priceUnit,
    this.weekdays,
    this.taggedChildIds,
    this.serviceScheduleId,
    this.timeSlotId,
  });

  factory OrderLine.fromJson(Map<String, dynamic> json) => OrderLine(
    lineId: json["line_id"],
    product: json["product"]?.toString(),
    productProvider: json["product_provider"]?.toString(),
    serviceProviderIcon: json["service_provider_icon"]?.toString(),
    city: json["city"]?.toString(),
    pricingType: json["pricing_type"]?.toString(),
    ageGroup: json["age_group"]?.toString(),
    location: json["location"]?.toString(),
    quantity: json["quantity"],
    priceUnit: json["price_unit"]?.toDouble(),
    weekdays: json["weekdays"] == null
        ? []
        : List<String>.from(json["weekdays"]),
    taggedChildIds: json["tagged_child_ids"] == null
        ? []
        : List<TaggedChildId>.from(
        json["tagged_child_ids"].map((x) => TaggedChildId.fromJson(x))),
    serviceScheduleId: json["service_schedule_id"] == false
        ? null
        : json["service_schedule_id"]?.toString(),
    timeSlotId: json["time_slot_id"] == false
        ? null
        : json["time_slot_id"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "line_id": lineId,
    "product": product,
    "product_provider": productProvider,
    "service_provider_icon": serviceProviderIcon,
    "city": city,
    "pricing_type": pricingType,
    "age_group": ageGroup,
    "location": location,
    "quantity": quantity,
    "price_unit": priceUnit,
    "weekdays": weekdays ?? [],
    "tagged_child_ids": taggedChildIds?.map((x) => x.toJson()).toList() ?? [],
    "service_schedule_id": serviceScheduleId,
    "time_slot_id": timeSlotId,
  };
}

/* ================= TAGGED CHILD ================= */
class TaggedChildId {
  int? childId;
  String? name;
  dynamic image;

  TaggedChildId({
    this.childId,
    this.name,
    this.image,
  });

  factory TaggedChildId.fromJson(Map<String, dynamic> json) => TaggedChildId(
    childId: json["child_id"],
    name: json["name"]?.toString(),
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "child_id": childId,
    "name": name,
    "image": image,
  };
}

/* ================= REWARDS ================= */
class Rewards {
  double? rewardBalance;
  double? redeemableAmount;

  Rewards({this.rewardBalance, this.redeemableAmount});

  factory Rewards.fromJson(Map<String, dynamic> json) => Rewards(
    rewardBalance: json["reward_balance"]?.toDouble(),
    redeemableAmount: json["redeemable_amount"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "reward_balance": rewardBalance,
    "redeemable_amount": redeemableAmount,
  };
}
