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
  String? lsaAnswerWithMarks;
  String? lsaScore;
  String? lsaBy;
  String? lsaTime;
  String? lsaRemark;

  factory AnalyserSurvey.fromJson(Map<String, dynamic> json) => AnalyserSurvey(
    lsaId: json["lsa_id"] as String?,
    lId: json["l_id"] as String?,
    aqId: json["aq_id"] as String?,
    lsaAnswer: json["lsa_answer"] as String?,
    lsaAnswerWithMarks: json["lsa_answer_with_marks"] as String?,
    lsaScore: json["lsa_score"] as String?,
    lsaBy: json["lsa_by"] as String?,
    lsaTime: json["lsa_time"] as String?,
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
    "lsa_time": lsaTime,
    "lsa_remark": lsaRemark,
  };
}
