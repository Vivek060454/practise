import 'dart:convert';

CreateContantResponseModel createContantResponseModelFromJson(String str) =>
    CreateContantResponseModel.fromJson(json.decode(str));

String createContantResponseModelToJson(CreateContantResponseModel data) =>
    json.encode(data.toJson());

class CreateContantResponseModel {
  CreateContantResponseModel({
    this.success,
    this.message,
    this.name,
    this.id,
    this.userid,
  });

  bool? success;
  String? message;
  String? name;
  String? id;
  String? userid;

  factory CreateContantResponseModel.fromJson(Map<String, dynamic> json) =>
      CreateContantResponseModel(
        success: json["success"] ?? false,
        message: json["message"] ?? '',
        name: json["name"] ?? '',
        id: json["id"] ?? '',
        userid: json["userid"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "success": success ?? false,
    "message": message ?? '',
    "name": name ?? '',
    "id": id ?? '',
    "userid": userid ?? '',
  };
}
