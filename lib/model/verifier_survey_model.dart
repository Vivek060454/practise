import 'dart:convert';

class VerifierSurveyModel {
  String? id;
  String? paybackMonth;
  String? margin;
  String? noOfStaff;
  String? capex;
  String? businessProjection1;
  String? businessProjection6;
  String? businessProjection12;
  String? businessProjection60;
  String? ratingBrandCommunication;
  String? ratingBusinessPotential;
  String? comments;
  String? locationId;
  String? createdAt;
  String? createdBy;

  VerifierSurveyModel({
    this.id,
    this.paybackMonth,
    this.margin,
    this.noOfStaff,
    this.capex,
    this.businessProjection1,
    this.businessProjection6,
    this.businessProjection12,
    this.businessProjection60,
    this.ratingBrandCommunication,
    this.ratingBusinessPotential,
    this.comments,
    this.locationId,
    this.createdAt,
    this.createdBy,
  });

  factory VerifierSurveyModel.fromJson(Map<String, dynamic> json) => VerifierSurveyModel(
    id: json["id"],
    paybackMonth: json["payback_month"],
    margin: json["margin"],
    noOfStaff: json["no_of_staff"],
    capex: json["capex"],
    businessProjection1: json["business_projection_1"],
    businessProjection6: json["business_projection_6"],
    businessProjection12: json["business_projection_12"],
    businessProjection60: json["business_projection_60"],
    ratingBrandCommunication: json["rating_brand_communication"],
    ratingBusinessPotential: json["rating_business_potential"],
    comments: json["comments"],
    locationId: json["l_id"],
    createdAt: json["created_at"],
    createdBy: json["created_by"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "payback_month": paybackMonth,
    "margin": margin,
    "no_of_staff": noOfStaff,
    "capex": capex,
    "business_projection_1": businessProjection1,
    "business_projection_6": businessProjection6,
    "business_projection_12": businessProjection12,
    "business_projection_60": businessProjection60,
    "rating_brand_communication": ratingBrandCommunication,
    "rating_business_potential": ratingBusinessPotential,
    "comments": comments,
    "l_id": locationId,
    "created_at": createdAt,
    "created_by": createdBy,
  };

  static VerifierSurveyModel fromJsonString(String str) =>
      VerifierSurveyModel.fromJson(json.decode(str));

  String toJsonString() => json.encode(toJson());
}