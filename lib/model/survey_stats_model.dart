import 'dart:convert';

class SurveyStats {
   final String? locationId;
   final bool? brokerSurvey;
  final bool? analyserSurvey;
  final bool? verifierSurvey;

  const SurveyStats({
     this.locationId,
     this.brokerSurvey,
     this.analyserSurvey,
     this.verifierSurvey,
  });

  // Factory constructor for JSON parsing
  factory SurveyStats.fromJson(Map<String, dynamic> json) => SurveyStats(
    locationId: json["location_id"],
    brokerSurvey: json["broker_survey"] ?? false,
    analyserSurvey: json["analyser_survey"] ?? false,
    verifierSurvey: json["verifier_survey"] ?? false,
  );

  // Converts object to JSON
  Map<String, dynamic> toJson() => {
    "location_id": locationId,
    "broker_survey": brokerSurvey,
    "analyser_survey": analyserSurvey,
    "verifier_survey": verifierSurvey,
  };

  // Creates a modified copy of the object
  SurveyStats copyWith({
    String? locationId,
    bool? brokerSurvey,
    bool? analyserSurvey,
    bool? verifierSurvey,
  }) {
    return SurveyStats(
      locationId: locationId ?? this.locationId,
      brokerSurvey: brokerSurvey ?? this.brokerSurvey,
      analyserSurvey: analyserSurvey ?? this.analyserSurvey,
      verifierSurvey: verifierSurvey ?? this.verifierSurvey,
    );
  }
}
