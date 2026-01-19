import 'dart:convert';

class VerifierToAdminResponse {
  String lStage;
  String lsStageTime;
  String lsStageBy;
  String lId;

  VerifierToAdminResponse({
    required this.lStage,
    required this.lsStageTime,
    required this.lsStageBy,
    required this.lId,
  });

  factory VerifierToAdminResponse.fromJson(Map<String, dynamic> json) =>
      VerifierToAdminResponse(
        lStage: json["l_stage"] ?? "",
        lsStageTime: json["ls_stage_time"] ?? "",
        lsStageBy: json["ls_stage_by"] ?? "",
        lId: json["l_id"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "l_stage": lStage,
    "ls_stage_time": lsStageTime,
    "ls_stage_by": lsStageBy,
    "l_id": lId,
  };

  static VerifierToAdminResponse fromJsonString(String str) =>
      VerifierToAdminResponse.fromJson(json.decode(str));

  String toJsonString() => json.encode(toJson());
}
