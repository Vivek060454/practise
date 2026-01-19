import 'dart:convert';

QuestionModel questionModelFromJson(String str) =>
    QuestionModel.fromJson(json.decode(str));

String questionModelToJson(QuestionModel data) => json.encode(data.toJson());

class QuestionModel {
    final List<Datum>? data;
    final String? status;

    const QuestionModel({
        this.data,
        this.status,
    });

    factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
        data: (json["data"] as List<dynamic>?)
            ?.map((item) => Datum.fromJson(item))
            .toList(),
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "data": data?.map((item) => item.toJson()).toList(),
        "status": status,
    };
}

class Datum {
    final String? bqId;
    final String? bQuestion;
    final String? active;
    final String? questionType;
    final int? minValue;
    final int? maxValue;
    final String? options;
    final String? optionsWithLevel2;
    final String? qId;
    final String? question;

    const Datum({
        this.bqId,
        this.bQuestion,
        this.active,
        this.questionType,
        this.minValue,
        this.maxValue,
        this.options,
        this.optionsWithLevel2,
        this.qId,
        this.question,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        bqId: json["bq_id"],
        bQuestion: json["b_question"],
        active: json["active"],
        questionType: json["question_type"],
        minValue: json["min_value"] as int?,
        maxValue: json["max_value"] as int?,
        options: json["options"],
        optionsWithLevel2: json["options_with_level_2"],
        qId: json["q_id"],
        question: json["question"],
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
        "q_id": qId,
        "question": question,
    };
}
