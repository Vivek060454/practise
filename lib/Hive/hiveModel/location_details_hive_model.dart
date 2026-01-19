import 'package:hive/hive.dart';

part 'LocationDetailsHiveModel.g.dart';

@HiveType(typeId: 3)
class LocationDetailsHiveModel extends HiveObject {
  @HiveField(0)
  String? ldId;

  @HiveField(1)
  String? lId;

  @HiveField(2)
  String? lAddr1;

  @HiveField(3)
  String? lAddr2;

  @HiveField(4)
  String? lLandmark;

  @HiveField(5)
  String? lSubcity;

  @HiveField(6)
  String? lCity;

  @HiveField(7)
  String? lPincode;

  @HiveField(8)
  String? lLat;

  @HiveField(9)
  String? lLong;

  @HiveField(10)
  String? lOtherDetails;

  @HiveField(11)
  String? lPhoto;

  @HiveField(12)
  String? lVideo;

  @HiveField(13)
  String? lPercentage;

  @HiveField(14)
  String? lPercentageAnalyser;

  @HiveField(15)
  String? bRating1;

  @HiveField(16)
  String? bRating2;

  @HiveField(17)
  String? bRating3;

  @HiveField(18)
  String? bRating4;

  @HiveField(19)
  String? bRating5;

  @HiveField(20)
  String? bRating6;

  @HiveField(21)
  String? aRatingFrB;

  @HiveField(22)
  String? aRatingFrL;

  @HiveField(23)
  String? lFloorPlan;

  @HiveField(24)
  String? lifeCycleFirstCut;

  @HiveField(25)
  String? heatMapFile;

  @HiveField(26)
  String? lifeCycleFinalCut;

  @HiveField(27)
  String? analyserRating;

  @HiveField(28)
  String? locationRating;

  @HiveField(29)
  String? lifeCycleFinalCutBy;

  @HiveField(30)
  String? lifeCycleFinalCutTime;

  @HiveField(31)
  String? analyserRatingBy;

  @HiveField(32)
  String? analyserRatingTime;

  @HiveField(33)
  String? locationRatingBy;

  @HiveField(34)
  String? locationRatingTime;

  @HiveField(35)
  String? heatMapUpdatedBy;

  @HiveField(36)
  String? heatMapUpdatedTime;

  @HiveField(37)
  String? analyserVideo;

  LocationDetailsHiveModel({
    this.ldId,
    this.lId,
    this.lAddr1,
    this.lAddr2,
    this.lLandmark,
    this.lSubcity,
    this.lCity,
    this.lPincode,
    this.lLat,
    this.lLong,
    this.lOtherDetails,
    this.lPhoto,
    this.lVideo,
    this.lPercentage,
    this.lPercentageAnalyser,
    this.bRating1,
    this.bRating2,
    this.bRating3,
    this.bRating4,
    this.bRating5,
    this.bRating6,
    this.aRatingFrB,
    this.aRatingFrL,
    this.lFloorPlan,
    this.lifeCycleFirstCut,
    this.heatMapFile,
    this.lifeCycleFinalCut,
    this.analyserRating,
    this.locationRating,
    this.lifeCycleFinalCutBy,
    this.lifeCycleFinalCutTime,
    this.analyserRatingBy,
    this.analyserRatingTime,
    this.locationRatingBy,
    this.locationRatingTime,
    this.heatMapUpdatedBy,
    this.heatMapUpdatedTime,
    this.analyserVideo,
  });

  factory LocationDetailsHiveModel.fromJson(Map<String, dynamic> json) => LocationDetailsHiveModel(
    ldId: json['ld_id'] ?? '',
    lId: json['l_id'] ?? '',
    lAddr1: json['l_addr_1'] ?? '',
    lAddr2: json['l_addr_2'] ?? '',
    lLandmark: json['l_landmark'] ?? '',
    lSubcity: json['l_subcity'] ?? '',
    lCity: json['l_city'] ?? '',
    lPincode: json['l_pincode'] ?? '',
    lLat: json['l_lat'] ?? '',
    lLong: json['l_long'] ?? '',
    lOtherDetails: json['l_other_details'] ?? '',
    lPhoto: json['l_photo'] ?? '',
    lVideo: json['l_video'] ?? '',
    lPercentage: json['l_percentage'] ?? '',
    lPercentageAnalyser: json['l_percentage_analyser'] ?? '',
    bRating1: json['b_rating_1'] ?? '',
    bRating2: json['b_rating_2'] ?? '',
    bRating3: json['b_rating_3'] ?? '',
    bRating4: json['b_rating_4'] ?? '',
    bRating5: json['b_rating_5'] ?? '',
    bRating6: json['b_rating_6'] ?? '',
    aRatingFrB: json['a_rating_fr_b'] ?? '',
    aRatingFrL: json['a_rating_fr_l'] ?? '',
    lFloorPlan: json['l_floor_plan'] ?? '',
    lifeCycleFirstCut: json['life_cycle_first_cut'] ?? '',
    heatMapFile: json['heat_map_file'] ?? '',
    lifeCycleFinalCut: json['life_cycle_final_cut'] ?? '',
    analyserRating: json['analyser_rating'] ?? '',
    locationRating: json['location_rating'] ?? '',
    lifeCycleFinalCutBy: json['life_cycle_final_cut_by'] ?? '',
    lifeCycleFinalCutTime: json['life_cycle_final_cut_time'] ?? '',
    analyserRatingBy: json['analyser_rating_by'] ?? '',
    analyserRatingTime: json['analyser_rating_time'] ?? '',
    locationRatingBy: json['location_rating_by'] ?? '',
    locationRatingTime: json['location_rating_time'] ?? '',
    heatMapUpdatedBy: json['heat_map_updated_by'] ?? '',
    heatMapUpdatedTime: json['heat_map_updated_time'] ?? '',
    analyserVideo: json['analyser_video'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'ld_id': ldId ?? '',
    'l_id': lId ?? '',
    'l_addr_1': lAddr1 ?? '',
    'l_addr_2': lAddr2 ?? '',
    'l_landmark': lLandmark ?? '',
    'l_subcity': lSubcity ?? '',
    'l_city': lCity ?? '',
    'l_pincode': lPincode ?? '',
    'l_lat': lLat ?? '',
    'l_long': lLong ?? '',
    'l_other_details': lOtherDetails ?? '',
    'l_photo': lPhoto ?? '',
    'l_video': lVideo ?? '',
    'l_percentage': lPercentage ?? '',
    'l_percentage_analyser': lPercentageAnalyser ?? '',
    'b_rating_1': bRating1 ?? '',
    'b_rating_2': bRating2 ?? '',
    'b_rating_3': bRating3 ?? '',
    'b_rating_4': bRating4 ?? '',
    'b_rating_5': bRating5 ?? '',
    'b_rating_6': bRating6 ?? '',
    'a_rating_fr_b': aRatingFrB ?? '',
    'a_rating_fr_l': aRatingFrL ?? '',
    'l_floor_plan': lFloorPlan ?? '',
    'life_cycle_first_cut': lifeCycleFirstCut ?? '',
    'heat_map_file': heatMapFile ?? '',
    'life_cycle_final_cut': lifeCycleFinalCut ?? '',
    'analyser_rating': analyserRating ?? '',
    'location_rating': locationRating ?? '',
    'life_cycle_final_cut_by': lifeCycleFinalCutBy ?? '',
    'life_cycle_final_cut_time': lifeCycleFinalCutTime ?? '',
    'analyser_rating_by': analyserRatingBy ?? '',
    'analyser_rating_time': analyserRatingTime ?? '',
    'location_rating_by': locationRatingBy ?? '',
    'location_rating_time': locationRatingTime ?? '',
    'heat_map_updated_by': heatMapUpdatedBy ?? '',
    'heat_map_updated_time': heatMapUpdatedTime ?? '',
    'analyser_video': analyserVideo ?? '',
  };
}
