class Form1ResponseModel {
  String? question;
  String? response;
  String? remark;

  Form1ResponseModel({
    this.question,
    this.response,
    this.remark,
  });

  factory Form1ResponseModel.fromJson(Map<String, dynamic> json) {
    return Form1ResponseModel(
      question: json["question"] ?? "",
      response: json["response"] ?? "",
      remark: json["remark"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "question": question ?? "",
    "response": response ?? "",
    "remark": remark ?? "",
  };
}
