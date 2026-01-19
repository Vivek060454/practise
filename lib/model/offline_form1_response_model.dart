import 'dart:convert';

OfflineForm1ResponseModel offlineForm1ResponseModelFromJson(String str) =>
    OfflineForm1ResponseModel.fromJson(json.decode(str));

String offlineForm1ResponseModelToJson(OfflineForm1ResponseModel data) =>
    json.encode(data.toJson());

class OfflineForm1ResponseModel {
  final String? form1QuestionId;
  final String? responseJson;
  final String? userId;
  final String? createdAt;
  final String? locationId;
  final String? locationDetailId;

  const OfflineForm1ResponseModel({
    this.form1QuestionId,
    this.responseJson,
    this.userId,
    this.createdAt,
    this.locationId,
    this.locationDetailId,
  });

  factory OfflineForm1ResponseModel.fromJson(Map<String, dynamic> json) =>
      OfflineForm1ResponseModel(
        form1QuestionId: json["form_1_question_id"],
        responseJson: json["response_json"],
        userId: json["user_id"],
        createdAt: json["created_at"],
        locationId: json["location_id"],
        locationDetailId: json["location_detail_id"],
      );

  Map<String, dynamic> toJson() => {
    "form_1_question_id": form1QuestionId,
    "response_json": responseJson,
    "user_id": userId,
    "created_at": createdAt,
    "location_id": locationId,
    "location_detail_id": locationDetailId,
  };
}
