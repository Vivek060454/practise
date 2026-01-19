import 'package:hive/hive.dart';

part 'VerifierResponseHiveModel.g.dart';

@HiveType(typeId: 9)
class VerifierResponseHiveModel extends HiveObject {
  @HiveField(0)
  String? paybackMonth;
  @HiveField(1)
  String? margin;
  @HiveField(2)
  String? noOfStaff;
  @HiveField(3)
  String? capex;
  @HiveField(4)
  String? businessProjection1;
  @HiveField(5)
  String? businessProjection6;
  @HiveField(6)
  String? businessProjection12;
  @HiveField(7)
  String? businessProjection60;
  @HiveField(8)
  String? ratingBrandCommunication;
  @HiveField(9)
  String? ratingBusinessPotential;
  @HiveField(10)
  String? comments;
  @HiveField(11)
  String? lId;
  @HiveField(12)
  String? createdAt;
  @HiveField(13)
  String? createdBy;

  VerifierResponseHiveModel({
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
    this.lId,
    this.createdAt,
    this.createdBy,
  });

  factory VerifierResponseHiveModel.fromJson(Map<String, dynamic> json) => VerifierResponseHiveModel(
    paybackMonth: json["payback_month"] as String?,
    margin: json["margin"] as String?,
    noOfStaff: json["no_of_staff"] as String?,
    capex: json["capex"] as String?,
    businessProjection1: json["business_projection_1"] as String?,
    businessProjection6: json["business_projection_6"] as String?,
    businessProjection12: json["business_projection_12"] as String?,
    businessProjection60: json["business_projection_60"] as String?,
    ratingBrandCommunication: json["rating_brand_communication"] as String?,
    ratingBusinessPotential: json["rating_business_potential"] as String?,
    comments: json["comments"] as String?,
    lId: json["l_id"] as String?,
    createdAt: json["created_at"] as String?,
    createdBy: json["created_by"] as String?,
  );

  Map<String, dynamic> toJson() => {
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
    "l_id": lId,
    "created_at": createdAt,
    "created_by": createdBy,
  };
}
