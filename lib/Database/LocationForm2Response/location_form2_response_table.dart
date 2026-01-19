class LocationForm2Response {
  LocationForm2Response({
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

  String? id;
  String? locationId;
  String? sAnalysisJson;
  String? wAnalysisJson;
  String? oAnalysisJson;
  String? tAnalysisJson;
  String? rAnalysisJson;
  String? userId;
  String? createdAt;

  factory LocationForm2Response.fromJson(Map<String, dynamic> json) => LocationForm2Response(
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
