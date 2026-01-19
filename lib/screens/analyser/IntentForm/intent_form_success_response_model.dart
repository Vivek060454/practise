import 'dart:convert';

IntentFormSuccessModel intentFormSuccessModelFromJson(String str) =>
    IntentFormSuccessModel.fromJson(json.decode(str));

String intentFormSuccessModelToJson(IntentFormSuccessModel data) =>
    json.encode(data.toJson());

class IntentFormSuccessModel {
  IntentFormSuccessModel({
    this.msg,
  });

  String? msg; // Make msg nullable

  factory IntentFormSuccessModel.fromJson(Map<String, dynamic> json) {
    return IntentFormSuccessModel(
      msg: json["msg"] as String?, // Handle msg being nullable
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "msg": msg, // msg can be null
    };
  }
}

