import 'package:hive/hive.dart';
part 'LocationForm1HiveModel.g.dart';

@HiveType(typeId: 0)
class LocationForm1HiveModel extends HiveObject {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? locationId;
  @HiveField(2)
  String? form1QuestionId;
  @HiveField(3)
  String? responseJson;
  @HiveField(4)
  String? locationDetailId;
  @HiveField(5)
  String? userId;
  @HiveField(6)
  String? createdAt;

  LocationForm1HiveModel({
    this.id,
    this.locationId,
    this.form1QuestionId,
    this.responseJson,
    this.locationDetailId,
    this.userId,
    this.createdAt,
  });

  factory LocationForm1HiveModel.fromJson(Map<String, dynamic> json) => LocationForm1HiveModel(
    id: json["id"],
    locationId: json["location_id"],
    form1QuestionId: json["form1_question_id"],
    responseJson: json["response_json"],
    locationDetailId: json["location_detail_id"],
    userId: json["user_id"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "location_id": locationId,
    "form1_question_id": form1QuestionId,
    "response_json": responseJson,
    "location_detail_id": locationDetailId,
    "user_id": userId,
    "created_at": createdAt,
  };
}
