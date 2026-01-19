import 'dart:convert';

SubAnswerModel subAnswerModelFromJson(String str) =>
    SubAnswerModel.fromJson(json.decode(str));

String subAnswerModelToJson(SubAnswerModel data) => json.encode(data.toJson());

class SubAnswerModel {
  final String? subAnsLabel;
  final String? subAns;

  const SubAnswerModel({
    this.subAnsLabel,
    this.subAns,
  });

  factory SubAnswerModel.fromJson(Map<String, dynamic> json) => SubAnswerModel(
    subAnsLabel: json["sub_ans_label"],
    subAns: json["sub_ans"],
  );

  Map<String, dynamic> toJson() => {
    "sub_ans_label": subAnsLabel,
    "sub_ans": subAns,
  };

  // Allows modifications to specific fields without creating a new object
  SubAnswerModel copyWith({
    String? subAnsLabel,
    String? subAns,
  }) {
    return SubAnswerModel(
      subAnsLabel: subAnsLabel ?? this.subAnsLabel,
      subAns: subAns ?? this.subAns,
    );
  }
}
