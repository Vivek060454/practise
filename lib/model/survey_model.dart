import 'dart:convert';

SurveyModel surveyModelFromJson(String str) =>
    SurveyModel.fromJson(json.decode(str));

String surveyModelToJson(SurveyModel data) => json.encode(data.toJson());

class SurveyModel {
  final String? bqId;
  final String? bQuestion;
  final String? active;
  final String? questionType;
  final dynamic minValue;
  final dynamic maxValue;
  final dynamic options;
  final dynamic optionsWithLevel2;
  final String? question;
  final String? lsAnswer;
  final dynamic lsAnswerWithMarks;

  const SurveyModel({
    this.bqId,
    this.bQuestion,
    this.active,
    this.questionType,
    this.minValue,
    this.maxValue,
    this.options,
    this.optionsWithLevel2,
    this.question,
    this.lsAnswer,
    this.lsAnswerWithMarks,
  });

  factory SurveyModel.fromJson(Map<String, dynamic> json) => SurveyModel(
    bqId: json["bq_id"],
    bQuestion: json["b_question"],
    active: json["active"],
    questionType: json["question_type"],
    minValue: json["min_value"],
    maxValue: json["max_value"],
    options: json["options"],
    optionsWithLevel2: json["options_with_level_2"],
    question: json["question"],
    lsAnswer: json["ls_answer"],
    lsAnswerWithMarks: json["ls_answer_with_marks"],
  );

  Map<String, dynamic> toJson() => {
    "bq_id": bqId,
    "b_question": bQuestion,
    "active": active,
    "question_type": questionType,
    "min_value": minValue,
    "max_value": maxValue,
    "options": options,
    "options_with_level_2": optionsWithLevel2,
    "question": question,
    "ls_answer": lsAnswer,
    "ls_answer_with_marks": lsAnswerWithMarks,
  };

  // Allows modification of specific fields while keeping the rest unchanged
  SurveyModel copyWith({
    String? bqId,
    String? bQuestion,
    String? active,
    String? questionType,
    dynamic minValue,
    dynamic maxValue,
    dynamic options,
    dynamic optionsWithLevel2,
    String? question,
    String? lsAnswer,
    dynamic lsAnswerWithMarks,
  }) {
    return SurveyModel(
      bqId: bqId ?? this.bqId,
      bQuestion: bQuestion ?? this.bQuestion,
      active: active ?? this.active,
      questionType: questionType ?? this.questionType,
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      options: options ?? this.options,
      optionsWithLevel2: optionsWithLevel2 ?? this.optionsWithLevel2,
      question: question ?? this.question,
      lsAnswer: lsAnswer ?? this.lsAnswer,
      lsAnswerWithMarks: lsAnswerWithMarks ?? this.lsAnswerWithMarks,
    );
  }
}
