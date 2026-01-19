import 'dart:convert';

TimelineResponseModel timelineResponseModelFromJson(String str) =>
    TimelineResponseModel.fromJson(json.decode(str));

String timelineResponseModelToJson(TimelineResponseModel data) =>
    json.encode(data.toJson());

class TimelineResponseModel {
  TimelineResponseModel({
    required this.success,
  });

  List<Success> success;

  factory TimelineResponseModel.fromJson(Map<String, dynamic> json) =>
      TimelineResponseModel(
        success: (json["success"] as List<dynamic>?)
            ?.map((x) => Success.fromJson(x))
            .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
    "success": success.map((x) => x.toJson()).toList(),
  };
}

class Success {
  Success({
    required this.id,
    required this.lName,
    required this.lId,
    required this.question,
    required this.options,
    required this.answer,
    required this.answeredBy,
    required this.answeredByName,
    required this.answeredOn,
    required this.tatDate,
    required this.remark,
    this.isSubmitted,
  });

  String id;
  LName lName;
  String lId;
  String question;
  String options;
  Answer answer;
  String answeredBy;
  AnsweredByName answeredByName;
  DateTime answeredOn;
  DateTime tatDate;
  String remark;
  dynamic isSubmitted;

  factory Success.fromJson(Map<String, dynamic> json) => Success(
    id: json["id"] ?? "",
    lName: lNameValues.map[json["l_name"]] ?? LName.UNKNOWN,
    lId: json["l_id"] ?? "",
    question: json["question"] ?? "",
    options: json["options"] ?? "",
    answer: answerValues.map[json["answer"]] ?? Answer.UNKNOWN,
    answeredBy: json["answered_by"] ?? "",
    answeredByName:
    answeredByNameValues.map[json["answered_by_name"]] ?? AnsweredByName.UNKNOWN,
    answeredOn: DateTime.tryParse(json["answered_on"] ?? "") ?? DateTime(2000),
    tatDate: DateTime.tryParse(json["tat_date"] ?? "") ?? DateTime(2000),
    remark: json["remark"] ?? "",
    isSubmitted: json["is_submitted"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "l_name": lNameValues.reverse[lName],
    "l_id": lId,
    "question": question,
    "options": options,
    "answer": answerValues.reverse[answer],
    "answered_by": answeredBy,
    "answered_by_name": answeredByNameValues.reverse[answeredByName],
    "answered_on": answeredOn.toIso8601String(),
    "tat_date": tatDate.toIso8601String(),
    "remark": remark,
    "is_submitted": isSubmitted,
  };
}

enum Answer { YES, UNKNOWN }

final answerValues = EnumValues({"Yes": Answer.YES}, Answer.UNKNOWN);

enum AnsweredByName { ADMIN, UNKNOWN }

final answeredByNameValues = EnumValues({"admin": AnsweredByName.ADMIN}, AnsweredByName.UNKNOWN);

enum LName { AURANGABAD_NIRALA_BAZAR, UNKNOWN }

final lNameValues = EnumValues(
    {"Aurangabad Nirala Bazar": LName.AURANGABAD_NIRALA_BAZAR}, LName.UNKNOWN);

class EnumValues<T> {
  final Map<String, T> map;
  final T defaultValue;
  late final Map<T, String> _reverseMap;

  EnumValues(this.map, this.defaultValue) {
    _reverseMap = map.map((k, v) => MapEntry(v, k));
  }

  Map<T, String> get reverse => _reverseMap;
}
