import 'dart:convert';

IntentFormModel intentFormModelFromJson(String str) => IntentFormModel.fromJson(json.decode(str));

String intentFormModelToJson(IntentFormModel data) => json.encode(data.toJson());

class IntentFormModel {
  IntentFormModel({
    this.data,
  });

  // Make data nullable, as it's already being defined as List<Datum>?
  List<Datum>? data;

  factory IntentFormModel.fromJson(Map<String, dynamic> json) {
    // Safely handle the null value of "data" key in JSON
    return IntentFormModel(
      data: json["data"] != null
          ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    // Safely handle null value for data when converting to JSON
    return {
      "data": data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : null,
    };
  }
}

class Datum {
  Datum({
    this.questionId,
    this.question,
    this.questionType,
    this.status,
    this.answer,
  });

  String? questionId; // Make questionId nullable if it can be null
  String? question; // Make question nullable if it can be null
  String? questionType; // Make questionType nullable if it can be null
  String? status; // Make status nullable if it can be null
  String? answer; // Make answer nullable if it can be null

  factory Datum.fromJson(Map<String, dynamic> json) {
    // Handle null values for each field individually
    return Datum(
      questionId: json["question_id"],
      question: json["question"],
      questionType: json["question_type"],
      status: json["status"],
      answer: json["answer"], // null is allowed for answer, so no need to check here
    );
  }

  Map<String, dynamic> toJson() {
    // If the fields can be null, add null checks when serializing them
    return {
      "question_id": questionId,
      "question": question,
      "question_type": questionType,
      "status": status,
      "answer": answer, // null is allowed for answer, so no need to check here
    };
  }
}

