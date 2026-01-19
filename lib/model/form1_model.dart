import 'dart:convert';

List<Form1Model> form1ModelFromJson(String str) =>
    List<Form1Model>.from(json.decode(str).map((x) => Form1Model.fromJson(x)));

String form1ModelToJson(List<Form1Model> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Form1Model {
    String? id;
    String? name;
    String? questionJson;

    Form1Model({
        this.id,
        this.name,
        this.questionJson,
    });

    factory Form1Model.fromJson(Map<String, dynamic> json) {
        return Form1Model(
            id: json["id"] ?? "",
            name: json["name"] ?? "",
            questionJson: json["question_json"] ?? "",
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id ?? "",
        "name": name ?? "",
        "question_json": questionJson ?? "",
    };
}
