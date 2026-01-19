import 'dart:convert';

ApprovedLocationModel approvedLocationModelFromJson(String str) =>
    ApprovedLocationModel.fromJson(json.decode(str));

String approvedLocationModelToJson(ApprovedLocationModel data) =>
    json.encode(data.toJson());

class ApprovedLocationModel {
  ApprovedLocationModel({this.data});

  List<Datum>? data;

  factory ApprovedLocationModel.fromJson(Map<String, dynamic> json) =>
      ApprovedLocationModel(
        data: json["data"] != null
            ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
    "data": data?.map((x) => x.toJson()).toList() ?? [],
  };
}

class Datum {
  Datum({
    this.lId,
    this.lCode,
    this.lName,
    this.brokerName,
    this.lCreatedTime,
    this.lPercentage,
    this.uId,
  });

  String? lId;
  String? lCode;
  String? lName;
  String? brokerName;
  DateTime? lCreatedTime;
  String? lPercentage;
  String? uId;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    lId: json["l_id"] ?? '',
    lCode: json["l_code"] ?? '',
    lName: json["l_name"] ?? '',
    brokerName: json["broker_name"] ?? '',
    lCreatedTime: json["l_created_time"] != null
        ? DateTime.tryParse(json["l_created_time"])
        : null,
    lPercentage: json["l_percentage"], // Already nullable
    uId: json["u_id"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "l_id": lId ?? '',
    "l_code": lCode ?? '',
    "l_name": lName ?? '',
    "broker_name": brokerName ?? '',
    "l_created_time": lCreatedTime?.toIso8601String(),
    "l_percentage": lPercentage,
    "u_id": uId ?? '',
  };
}
