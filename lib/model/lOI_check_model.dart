import 'dart:convert';

LoIcheckModel loIcheckModelFromJson(String str) =>
    LoIcheckModel.fromJson(json.decode(str));

String loIcheckModelToJson(LoIcheckModel data) => json.encode(data.toJson());

class LoIcheckModel {
  final String? msg;

  const LoIcheckModel({this.msg});

  factory LoIcheckModel.fromJson(Map<String, dynamic> json) => LoIcheckModel(
    msg: json["msg"],
  );

  Map<String, dynamic> toJson() => {
    "msg": msg,
  };
}
