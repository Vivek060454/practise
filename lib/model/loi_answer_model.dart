import 'dart:convert';

LoiAnswerModel loiAnswerModelFromJson(String str) =>
    LoiAnswerModel.fromJson(json.decode(str));

String loiAnswerModelToJson(LoiAnswerModel data) =>
    json.encode(data.toJson());

class LoiAnswerModel {
  final List<Datum>? data;

  LoiAnswerModel({this.data});

  factory LoiAnswerModel.fromJson(Map<String, dynamic> json) => LoiAnswerModel(
    data: json["data"] != null
        ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "data": data?.map((x) => x.toJson()).toList() ?? [],
  };
}

class Datum {
  final String? id;
  final String? questionId;
  final String? question;
  final String? questionType;
  final String? answer;
  final String? remark;
  final String? locationId;
  final String? createdBy;

  const Datum({
    this.id,
    this.questionId,
    this.question,
    this.questionType,
    this.answer,
    this.remark,
    this.locationId,
    this.createdBy,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    questionId: json["question_id"],
    question: json["question"],
    questionType: json["question_type"],
    answer: json["answer"],
    remark: json["remark"],
    locationId: json["location_id"],
    createdBy: json["created_by"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "question_id": questionId,
    "question": question,
    "question_type": questionType,
    "answer": answer,
    "remark": remark,
    "location_id": locationId,
    "created_by": createdBy,
  };
}
