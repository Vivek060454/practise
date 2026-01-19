class DashboardModel {
  Success? success;

  DashboardModel({this.success});

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      success: json['success'] != null ? Success.fromJson(json['success']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success?.toJson(),
    };
  }
}

class Success {
  String? surveyFilled;
  String? form1Response;
  String? lifecycleFirstCut;
  String? form2Response;
  String? changeNameFlag;

  Success({
    this.surveyFilled,
    this.form1Response,
    this.lifecycleFirstCut,
    this.form2Response,
    this.changeNameFlag,
  });

  factory Success.fromJson(Map<String, dynamic> json) {
    return Success(
      surveyFilled: json['survey_filled'] ?? '',
      form1Response: json['form_1_response'] ?? '',
      lifecycleFirstCut: json['lifecycle_first_cut'] ?? '',
      form2Response: json['form_2_response'] ?? '',
      changeNameFlag: json['change_name_flag'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "survey_filled": surveyFilled ?? '',
      "form_1_response": form1Response ?? '',
      "lifecycle_first_cut": lifecycleFirstCut ?? '',
      "form_2_response": form2Response ?? '',
      "change_name_flag": changeNameFlag ?? '',
    };
  }
}
