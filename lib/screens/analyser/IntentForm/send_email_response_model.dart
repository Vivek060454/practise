// To parse this JSON data, do
//
//     final sendEmailResponseModel = sendEmailResponseModelFromJson(jsonString);

import 'dart:convert';

SendEmailResponseModel sendEmailResponseModelFromJson(String str) => SendEmailResponseModel.fromJson(json.decode(str));

String sendEmailResponseModelToJson(SendEmailResponseModel data) => json.encode(data.toJson());

class SendEmailResponseModel {
  SendEmailResponseModel({
    this.success,
  });

  String? success;

  factory SendEmailResponseModel.fromJson(Map<String, dynamic> json) => SendEmailResponseModel(
    success: json["success"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
  };
}
