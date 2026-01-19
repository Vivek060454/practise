// To parse this JSON data, do
//
//     final syncLocation = syncLocationFromJson(jsonString);

import 'dart:convert';

SyncLocation syncLocationFromJson(String str) => SyncLocation.fromJson(json.decode(str));

String syncLocationToJson(SyncLocation data) => json.encode(data.toJson());



class SyncLocation {
  SyncLocation({
    this.msg,
    this.locationMaster,
    this.locationDetails,
    this.locationStage,
    this.scheduleMeeting,
    this.brokerSurvey,
    this.analyserSurvey,
    this.verifierResponse,
    this.locationForm1Response,
    this.locationForm2Response,
    this.allUsers,
  });

  String? msg;
  List<Map<String, String>>? locationMaster;
  List<Map<String, String>>? locationDetails;
  List<LocationStage>? locationStage;
  List<dynamic>? scheduleMeeting;
  List<BrokerSurvey>? brokerSurvey;
  List<AnalyserSurvey>? analyserSurvey;
  List<Map<String, String>>? verifierResponse;
  List<LocationForm1Response>? locationForm1Response;
  List<LocationForm2Response>? locationForm2Response;
  List<AllUser>? allUsers;

  factory SyncLocation.fromJson(Map<String, dynamic> json) => SyncLocation(
    msg: json["msg"] as String?,
    locationMaster: json["location_master"] != null
        ? List<Map<String, String>>.from(json["location_master"].map((x) =>
        Map.from(x).map((k, v) => MapEntry<String, String>(k, v ?? ""))))
        : null,
    locationDetails: json["location_details"] != null
        ? List<Map<String, String>>.from(json["location_details"].map((x) =>
        Map.from(x).map((k, v) => MapEntry<String, String>(k, v ?? ""))))
        : null,
    locationStage: json["location_stage"] != null
        ? List<LocationStage>.from(
        json["location_stage"].map((x) => LocationStage.fromJson(x)))
        : null,
    scheduleMeeting: json["schedule_meeting"] ?? [],
    brokerSurvey: json["broker_survey"] != null
        ? List<BrokerSurvey>.from(
        json["broker_survey"].map((x) => BrokerSurvey.fromJson(x)))
        : null,
    analyserSurvey: json["analyser_survey"] != null
        ? List<AnalyserSurvey>.from(
        json["analyser_survey"].map((x) => AnalyserSurvey.fromJson(x)))
        : null,
    verifierResponse: json["verifier_response"] != null
        ? List<Map<String, String>>.from(json["verifier_response"].map((x) =>
        Map.from(x).map((k, v) => MapEntry<String, String>(k, v ?? ""))))
        : null,
    locationForm1Response: json["location_form1_response"] != null
        ? List<LocationForm1Response>.from(json["location_form1_response"]
        .map((x) => LocationForm1Response.fromJson(x)))
        : null,
    locationForm2Response: json["location_form2_response"] != null
        ? List<LocationForm2Response>.from(json["location_form2_response"]
        .map((x) => LocationForm2Response.fromJson(x)))
        : null,
    allUsers: json["all_users"] != null
        ? List<AllUser>.from(
        json["all_users"].map((x) => AllUser.fromJson(x)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "msg": msg,
    "location_master": locationMaster
        ?.map((x) => Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))
        .toList(),
    "location_details": locationDetails
        ?.map((x) => Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))
        .toList(),
    "location_stage": locationStage?.map((x) => x.toJson()).toList(),
    "schedule_meeting": scheduleMeeting,
    "broker_survey": brokerSurvey?.map((x) => x.toJson()).toList(),
    "analyser_survey": analyserSurvey?.map((x) => x.toJson()).toList(),
    "verifier_response": verifierResponse
        ?.map((x) => Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))
        .toList(),
    "location_form1_response": locationForm1Response?.map((x) => x.toJson()).toList(),
    "location_form2_response": locationForm2Response?.map((x) => x.toJson()).toList(),
    "all_users": allUsers?.map((x) => x.toJson()).toList(),
  };
}


class AllUser {
  AllUser({
    this.uId,
    this.uName,
    this.uEmail,
    this.uType,
    this.uMobileNo,
  });

  String? uId;
  String? uName;
  String? uEmail;
  String? uType;
  String? uMobileNo;

  factory AllUser.fromJson(Map<String, dynamic> json) => AllUser(
    uId: json["u_id"] as String?,
    uName: json["u_name"] as String?,
    uEmail: json["u_email"] as String?,
    uType: json["u_type"] as String?,
    uMobileNo: json["u_mobile_no"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "u_id": uId,
    "u_name": uName,
    "u_email": uEmail,
    "u_type": uType,
    "u_mobile_no": uMobileNo,
  };
}


class AnalyserSurvey {
  AnalyserSurvey({
    this.lsaId,
    this.lId,
    this.aqId,
    this.lsaAnswer,
    this.lsaAnswerWithMarks,
    this.lsaScore,
    this.lsaBy,
    this.lsaTime,
    this.lsaRemark,
  });

  String? lsaId;
  String? lId;
  String? aqId;
  String? lsaAnswer;
  dynamic lsaAnswerWithMarks;
  String? lsaScore;
  String? lsaBy;
  DateTime? lsaTime;
  String? lsaRemark;

  factory AnalyserSurvey.fromJson(Map<String, dynamic> json) => AnalyserSurvey(
    lsaId: json["lsa_id"] as String?,
    lId: json["l_id"] as String?,
    aqId: json["aq_id"] as String?,
    lsaAnswer: json["lsa_answer"] as String?,
    lsaAnswerWithMarks: json["lsa_answer_with_marks"],
    lsaScore: json["lsa_score"] as String?,
    lsaBy: json["lsa_by"] as String?,
    lsaTime: json["lsa_time"] != null ? DateTime.tryParse(json["lsa_time"]) : null,
    lsaRemark: json["lsa_remark"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "lsa_id": lsaId,
    "l_id": lId,
    "aq_id": aqId,
    "lsa_answer": lsaAnswer,
    "lsa_answer_with_marks": lsaAnswerWithMarks,
    "lsa_score": lsaScore,
    "lsa_by": lsaBy,
    "lsa_time": lsaTime?.toIso8601String(),
    "lsa_remark": lsaRemark,
  };
}


class BrokerSurvey {
  BrokerSurvey({
    this.lsbId,
    this.lId,
    this.bqId,
    this.lsbAnswer,
    this.lsbAnswerWithMarks,
    this.lsbScore,
    this.lsbBy,
    this.lsbTime,
  });

  String? lsbId;
  String? lId;
  String? bqId;
  String? lsbAnswer;
  String? lsbAnswerWithMarks;
  String? lsbScore;
  String? lsbBy;
  DateTime? lsbTime;

  factory BrokerSurvey.fromJson(Map<String, dynamic> json) => BrokerSurvey(
    lsbId: json["lsb_id"] as String?,
    lId: json["l_id"] as String?,
    bqId: json["bq_id"] as String?,
    lsbAnswer: json["lsb_answer"] as String?,
    lsbAnswerWithMarks: json["lsb_answer_with_marks"] as String?,
    lsbScore: json["lsb_score"] as String?,
    lsbBy: json["lsb_by"] as String?,
    lsbTime: json["lsb_time"] != null ? DateTime.tryParse(json["lsb_time"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "lsb_id": lsbId,
    "l_id": lId,
    "bq_id": bqId,
    "lsb_answer": lsbAnswer,
    "lsb_answer_with_marks": lsbAnswerWithMarks,
    "lsb_score": lsbScore,
    "lsb_by": lsbBy,
    "lsb_time": lsbTime?.toIso8601String(),
  };
}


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
  DateTime? createdAt;

  factory LocationForm1Response.fromJson(Map<String, dynamic> json) => LocationForm1Response(
    id: json["id"] as String?,
    locationId: json["location_id"] as String?,
    form1QuestionId: json["form1_question_id"] as String?,
    responseJson: json["response_json"] as String?,
    locationDetailId: json["location_detail_id"] as String?,
    userId: json["user_id"] as String?,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "location_id": locationId,
    "form1_question_id": form1QuestionId,
    "response_json": responseJson,
    "location_detail_id": locationDetailId,
    "user_id": userId,
    "created_at": createdAt?.toIso8601String(),
  };
}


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
  DateTime? createdAt;

  factory LocationForm2Response.fromJson(Map<String, dynamic> json) => LocationForm2Response(
    id: json["id"] as String?,
    locationId: json["location_id"] as String?,
    sAnalysisJson: json["s_analysis_json"] as String?,
    wAnalysisJson: json["w_analysis_json"] as String?,
    oAnalysisJson: json["o_analysis_json"] as String?,
    tAnalysisJson: json["t_analysis_json"] as String?,
    rAnalysisJson: json["r_analysis_json"] as String?,
    userId: json["user_id"] as String?,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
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
    "created_at": createdAt?.toIso8601String(),
  };
}


class LocationStage {
  LocationStage({
    this.lsId,
    this.lId,
    this.lsStage,
    this.lsStageBy,
    this.lsStageTime,
  });

  String? lsId;
  String? lId;
  String? lsStage;
  String? lsStageBy;
  DateTime? lsStageTime;

  factory LocationStage.fromJson(Map<String, dynamic> json) => LocationStage(
    lsId: json["ls_id"] as String?,
    lId: json["l_id"] as String?,
    lsStage: json["ls_stage"] as String?,
    lsStageBy: json["ls_stage_by"] as String?,
    lsStageTime: json["ls_stage_time"] != null ? DateTime.tryParse(json["ls_stage_time"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "ls_id": lsId,
    "l_id": lId,
    "ls_stage": lsStage,
    "ls_stage_by": lsStageBy,
    "ls_stage_time": lsStageTime?.toIso8601String(),
  };
}

