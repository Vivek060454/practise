import 'sub_answer_model.dart';

class AnswerModel {
  String? qid;
  String? answer;
  String? type;
  List<SubAnswerModel>? subAnswers; // Renamed for camelCase consistency

  AnswerModel({this.qid, this.answer, this.type, this.subAnswers});

  String get getQId => qid ?? ''; // Default to empty string if null

  set setQId(String id) {
    qid = id;
  }

  String get getAnswer => answer ?? '';

  set setAnswer(String? ans) {
    answer = ans;
  }

  String get getType => type ?? '';

  set setType(String t) {
    type = t;
  }

  List<SubAnswerModel> get getListAnswers => subAnswers ?? []; // Default to empty list

  set setListAnswers(List<SubAnswerModel>? subAnswer) {
    subAnswers = subAnswer;
  }

  Map<String, dynamic> toJson() => {
    "qid": qid,
    "answer": answer,
    "type": type,
    "sub_answers": subAnswers?.map((sub) => sub.toJson()).toList() ?? [], // Handle null subAnswers
  };
}
