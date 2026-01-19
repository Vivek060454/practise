import 'dart:convert';

List<IntentFormResponseModel> intentFormResponseModelFromJson(String str) =>
    List<IntentFormResponseModel>.from(
        json.decode(str).map((x) => IntentFormResponseModel.fromJson(x)));

String intentFormResponseModelToJson(List<IntentFormResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class IntentFormResponseModel {
  IntentFormResponseModel({
    this.questionId,
    this.answer,
    this.remark,
    this.createdBy,
  });

  String? questionId; // Make questionId nullable if it can be null
  String? answer; // Make answer nullable if it can be null
  String? remark; // Make remark nullable if it can be null
  String? createdBy; // Make createdBy nullable if it can be null

  factory IntentFormResponseModel.fromJson(Map<String, dynamic> json) {
    return IntentFormResponseModel(
      questionId: json["question_id"] as String?,
      answer: json["answer"] as String?,
      remark: json["remark"] as String?,
      createdBy: json["created_by"] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "question_id": questionId,
      "answer": answer,
      "remark": remark,
      "created_by": createdBy,
    };
  }
}

