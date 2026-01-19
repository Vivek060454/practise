import 'package:hive/hive.dart';

part 'LocationForm2HiveModel.g.dart';

@HiveType(typeId: 6)
class LocationForm2HiveModel extends HiveObject {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? locationId;
  @HiveField(2)
  String? sAnalysisJson;
  @HiveField(3)
  String? wAnalysisJson;
  @HiveField(4)
  String? oAnalysisJson;
  @HiveField(5)
  String? tAnalysisJson;
  @HiveField(6)
  String? rAnalysisJson;
  @HiveField(7)
  String? userId;
  @HiveField(8)
  String? createdAt;

  LocationForm2HiveModel({
    this.id,
    this.locationId,
    this.sAnalysisJson,
    this.wAnalysisJson,
    this.oAnalysisJson,
    this.tAnalysisJson,
    this.rAnalysisJson,
    this.userId,
    this.createdAt,
  });

  factory LocationForm2HiveModel.fromJson(Map<String, dynamic> json) => LocationForm2HiveModel(
    id: json["id"] as String?,
    locationId: json["location_id"] as String?,
    sAnalysisJson: json["s_analysis_json"] as String?,
    wAnalysisJson: json["w_analysis_json"] as String?,
    oAnalysisJson: json["o_analysis_json"] as String?,
    tAnalysisJson: json["t_analysis_json"] as String?,
    rAnalysisJson: json["r_analysis_json"] as String?,
    userId: json["user_id"] as String?,
    createdAt: json["created_at"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "location_id": locationId,
    "s_analysis_json": sAnalysisJson,
    "w_analysis_json": wAnalysisJson,
    "o_analysis_json": oAnalysisJson,
    "t_analysis_json": tAnalysisJson,
    "r_analysis_json": rAnalysisJson,
    "user_id": userId,
    "created_at": createdAt,
  };
}
