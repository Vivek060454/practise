import 'package:hive/hive.dart';

part 'BrokerSurveyDetailsHiveModel.g.dart';

@HiveType(typeId: 5)
class BrokerSurveyDetailsHiveModel extends HiveObject {
  @HiveField(0)
  String? lsbId;

  @HiveField(1)
  String? lId;

  @HiveField(2)
  String? bqId;

  @HiveField(3)
  String? lsbAnswer;

  @HiveField(4)
  String? lsbAnswerWithMarks;

  @HiveField(5)
  String? lsbScore;

  @HiveField(6)
  String? lsbBy;

  @HiveField(7)
  String? lsbTime;

  BrokerSurveyDetailsHiveModel({
    this.lsbId,
    this.lId,
    this.bqId,
    this.lsbAnswer,
    this.lsbAnswerWithMarks,
    this.lsbScore,
    this.lsbBy,
    this.lsbTime,
  });

  factory BrokerSurveyDetailsHiveModel.fromJson(Map<String, dynamic> json) => BrokerSurveyDetailsHiveModel(
    lsbId: json["lsb_id"] ?? '',
    lId: json["l_id"] ?? '',
    bqId: json["bq_id"] ?? '',
    lsbAnswer: json["lsb_answer"] ?? '',
    lsbAnswerWithMarks: json["lsb_answer_with_marks"] ?? '',
    lsbScore: json["lsb_score"] ?? '',
    lsbBy: json["lsb_by"] ?? '',
    lsbTime: json["lsb_time"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "lsb_id": lsbId ?? '',
    "l_id": lId ?? '',
    "bq_id": bqId ?? '',
    "lsb_answer": lsbAnswer ?? '',
    "lsb_answer_with_marks": lsbAnswerWithMarks ?? '',
    "lsb_score": lsbScore ?? '',
    "lsb_by": lsbBy ?? '',
    "lsb_time": lsbTime ?? '',
  };
}
