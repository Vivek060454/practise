import 'dart:convert';
import 'package:wellness1/model/spinners_model.dart';

LoginGeneral loginGeneralFromJson(String str) =>
    LoginGeneral.fromJson(json.decode(str));

String loginGeneralToJson(LoginGeneral data) => json.encode(data.toJson());

class LoginGeneral {
    final String? msg;
    final UserData? userData;
    final List<LocationSpinner>? locationData;
    final List<ErQuestion>? brokerQuestion;
    final List<ErQuestion>? analyserQuestion;

    LoginGeneral({
        this.msg,
        this.userData,
        this.locationData,
        this.brokerQuestion,
        this.analyserQuestion,
    });

    factory LoginGeneral.fromJson(Map<String, dynamic> json) => LoginGeneral(
        msg: json["msg"],
        userData: json["user_data"] != null
            ? UserData.fromJson(json["user_data"])
            : null,
        locationData: json["location_data"] != null
            ? List<LocationSpinner>.from(json["location_data"]
            .map((x) => LocationSpinner.fromJson(x)))
            : [],
        brokerQuestion: json["broker_question"] != null
            ? List<ErQuestion>.from(json["broker_question"]
            .map((x) => ErQuestion.fromJson(x)))
            : [],
        analyserQuestion: json["analyser_question"] != null
            ? List<ErQuestion>.from(json["analyser_question"]
            .map((x) => ErQuestion.fromJson(x)))
            : [],
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "user_data": userData?.toJson(),
        "location_data":
        locationData?.map((x) => x.toJson()).toList() ?? [],
        "broker_question":
        brokerQuestion?.map((x) => x.toJson()).toList() ?? [],
        "analyser_question":
        analyserQuestion?.map((x) => x.toJson()).toList() ?? [],
    };
}

class ErQuestion {
    final String? aqId;
    final String? aQuestion;
    final String? active;
    final String? questionType;
    final int? minValue;
    final int? maxValue;
    final String? options;
    final String? optionsWithLevel2;
    final String? bqId;
    final String? bQuestion;

    ErQuestion({
        this.aqId,
        this.aQuestion,
        this.active,
        this.questionType,
        this.minValue,
        this.maxValue,
        this.options,
        this.optionsWithLevel2,
        this.bqId,
        this.bQuestion,
    });

    factory ErQuestion.fromJson(Map<String, dynamic> json) => ErQuestion(
        aqId: json["aq_id"],
        aQuestion: json["a_question"],
        active: json["active"],
        questionType: json["question_type"],
        minValue: json["min_value"] != null ? json["min_value"] as int : null,
        maxValue: json["max_value"] != null ? json["max_value"] as int : null,
        options: json["options"],
        optionsWithLevel2: json["options_with_level_2"],
        bqId: json["bq_id"],
        bQuestion: json["b_question"],
    );

    Map<String, dynamic> toJson() => {
        "aq_id": aqId,
        "a_question": aQuestion,
        "active": active,
        "question_type": questionType,
        "min_value": minValue,
        "max_value": maxValue,
        "options": options,
        "options_with_level_2": optionsWithLevel2,
        "bq_id": bqId,
        "b_question": bQuestion,
    };
}

class UserData {
    final String? uId;
    final String? uName;
    final String? uEmail;
    final String? uType;

    const UserData({
        this.uId,
        this.uName,
        this.uEmail,
        this.uType,
    });

    factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        uId: json["u_id"],
        uName: json["u_name"],
        uEmail: json["u_email"],
        uType: json["u_type"],
    );

    Map<String, dynamic> toJson() => {
        "u_id": uId,
        "u_name": uName,
        "u_email": uEmail,
        "u_type": uType,
    };
}
