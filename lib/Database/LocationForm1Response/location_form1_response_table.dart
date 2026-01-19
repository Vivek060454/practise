class LocationForm1Response {
  LocationForm1Response({
    this.id,
    this.locationId,
    this.form1QuestionId,
    this.responseJson,
    this.locationDetailId,
    this.userId,
    this.createdAt,
  });

  String? id;
  String? locationId;
  String? form1QuestionId;
  String? responseJson;
  String? locationDetailId;
  String? userId;
  String? createdAt;

  factory LocationForm1Response.fromJson(Map<String, dynamic> json) => LocationForm1Response(
    id: json["id"] as String?,
    locationId: json["location_id"] as String?,
    form1QuestionId: json["form1_question_id"] as String?,
    responseJson: json["response_json"] as String?,
    locationDetailId: json["location_detail_id"] as String?,
    userId: json["user_id"] as String?,
    createdAt: json["created_at"] as String?,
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
