import 'dart:convert';

OfflineAnalyserSurveyModel offlineAnalyserSurveyModelFromJson(String str) =>
    OfflineAnalyserSurveyModel.fromJson(json.decode(str));

String offlineAnalyserSurveyModelToJson(OfflineAnalyserSurveyModel data) =>
    json.encode(data.toJson());

class OfflineAnalyserSurveyModel {
  final String? lId;
  final String? userId;
  final String? analyserSurvey;
  final String? ratingForB;
  final String? ratingForL;
  final String? lPercentageAnalyser;
  final String? lAction;
  final String? invites;
  final String? selectedDate;
  final String? selectedTime;

  const OfflineAnalyserSurveyModel({
    this.lId,
    this.userId,
    this.analyserSurvey,
    this.ratingForB,
    this.ratingForL,
    this.lPercentageAnalyser,
    this.lAction,
    this.invites,
    this.selectedDate,
    this.selectedTime,
  });

  factory OfflineAnalyserSurveyModel.fromJson(Map<String, dynamic> json) =>
      OfflineAnalyserSurveyModel(
        lId: json["l_id"],
        userId: json["user_id"],
        analyserSurvey: json["analyser_survey"],
        ratingForB: json["rating_for_b"],
        ratingForL: json["rating_for_l"],
        lPercentageAnalyser: json["l_percentage_analyser"],
        lAction: json["l_action"],
        invites: json["invites"],
        selectedDate: json["selectedDate"],
        selectedTime: json["selectedTime"],
      );

  Map<String, dynamic> toJson() => {
    "l_id": lId,
    "user_id": userId,
    "analyser_survey": analyserSurvey,
    "rating_for_b": ratingForB,
    "rating_for_l": ratingForL,
    "l_percentage_analyser": lPercentageAnalyser,
    "l_action": lAction,
    "invites": invites,
    "selectedDate": selectedDate,
    "selectedTime": selectedTime,
  };
}
