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
  String? lsbTime;

  factory BrokerSurvey.fromJson(Map<String, dynamic> json) => BrokerSurvey(
    lsbId: json["lsb_id"] as String?,
    lId: json["l_id"] as String?,
    bqId: json["bq_id"] as String?,
    lsbAnswer: json["lsb_answer"] as String?,
    lsbAnswerWithMarks: json["lsb_answer_with_marks"] as String?,
    lsbScore: json["lsb_score"] as String?,
    lsbBy: json["lsb_by"] as String?,
    lsbTime: json["lsb_time"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "lsb_id": lsbId,
    "l_id": lId,
    "bq_id": bqId,
    "lsb_answer": lsbAnswer,
    "lsb_answer_with_marks": lsbAnswerWithMarks,
    "lsb_score": lsbScore,
    "lsb_by": lsbBy,
    "lsb_time": lsbTime,
  };
}
