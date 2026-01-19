import 'package:hive/hive.dart';

part 'AnalyserSurveyDetailsHiveModel.g.dart';

@HiveType(typeId: 4)
class AnalyserSurveyDetailsHiveModel extends HiveObject {
  @HiveField(0)
  String? lsaId;

  @HiveField(1)
  String? lId;

  @HiveField(2)
  String? aqId;

  @HiveField(3)
  String? lsaAnswer;

  @HiveField(4)
  String? lsaAnswerWithMarks;

  @HiveField(5)
  String? lsaScore;

  @HiveField(6)
  String? lsaBy;

  @HiveField(7)
  String? lsaTime;

  @HiveField(8)
  String? lsaRemark;

  AnalyserSurveyDetailsHiveModel({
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

  factory AnalyserSurveyDetailsHiveModel.fromJson(Map<String, dynamic> json) => AnalyserSurveyDetailsHiveModel(
    lsaId: json["lsa_id"] ?? '',
    lId: json["l_id"] ?? '',
    aqId: json["aq_id"] ?? '',
    lsaAnswer: json["lsa_answer"] ?? '',
    lsaAnswerWithMarks: json["lsa_answer_with_marks"] ?? '',
    lsaScore: json["lsa_score"] ?? '',
    lsaBy: json["lsa_by"] ?? '',
    lsaTime: json["lsa_time"] ?? '',
    lsaRemark: json["lsa_remark"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "lsa_id": lsaId ?? '',
    "l_id": lId ?? '',
    "aq_id": aqId ?? '',
    "lsa_answer": lsaAnswer ?? '',
    "lsa_answer_with_marks": lsaAnswerWithMarks ?? '',
    "lsa_score": lsaScore ?? '',
    "lsa_by": lsaBy ?? '',
    "lsa_time": lsaTime ?? '',
    "lsa_remark": lsaRemark ?? '',
  };
}
