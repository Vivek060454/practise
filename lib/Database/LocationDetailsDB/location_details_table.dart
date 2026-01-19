class LocationDetailsTable {
  String? msg;
  List<LocationDetails>? locationDetails;

  LocationDetailsTable({this.msg, this.locationDetails});

  factory LocationDetailsTable.fromJson(Map<String, dynamic> json) {
    return LocationDetailsTable(
      msg: json['msg'] as String?,
      locationDetails: (json['location_details'] as List<dynamic>?)
          ?.map((e) => LocationDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'msg': msg,
      'location_details': locationDetails?.map((e) => e.toJson()).toList(),
    };
  }
}

class LocationDetails {
  String? ldId;
  String? lId;
  String? lAddr1;
  String? lAddr2;
  String? lLandmark;
  String? lSubcity;
  String? lCity;
  String? lPincode;
  String? lLat;
  String? lLong;
  String? lOtherDetails;
  String? lPhoto;
  String? lVideo;
  String? lPercentage;
  String? lPercentageAnalyser;
  String? bRating1;
  String? bRating2;
  String? bRating3;
  String? bRating4;
  String? bRating5;
  String? bRating6;
  String? aRatingFrB;
  String? aRatingFrL;
  String? lFloorPlan;
  String? lifeCycleFirstCut;
  String? heatMapFile;
  String? lifeCycleFinalCut;
  String? analyserRating;
  String? locationRating;
  String? lifeCycleFinalCutBy;
  String? lifeCycleFinalCutTime;
  String? analyserRatingBy;
  String? analyserRatingTime;
  String? locationRatingBy;
  String? locationRatingTime;
  String? heatMapUpdatedBy;
  String? heatMapUpdatedTime;

  LocationDetails({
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
  });

  factory LocationDetails.fromJson(Map<String, dynamic> json) {
    return LocationDetails(
      ldId: json['ld_id'] as String?,
      lId: json['l_id'] as String?,
      lAddr1: json['l_addr_1'] as String?,
      lAddr2: json['l_addr_2'] as String?,
      lLandmark: json['l_landmark'] as String?,
      lSubcity: json['l_subcity'] as String?,
      lCity: json['l_city'] as String?,
      lPincode: json['l_pincode'] as String?,
      lLat: json['l_lat'] as String?,
      lLong: json['l_long'] as String?,
      lOtherDetails: json['l_other_details'] as String?,
      lPhoto: json['l_photo'] as String?,
      lVideo: json['l_video'] as String?,
      lPercentage: json['l_percentage'] as String?,
      lPercentageAnalyser: json['l_percentage_analyser'] as String?,
      bRating1: json['b_rating_1'] as String?,
      bRating2: json['b_rating_2'] as String?,
      bRating3: json['b_rating_3'] as String?,
      bRating4: json['b_rating_4'] as String?,
      bRating5: json['b_rating_5'] as String?,
      bRating6: json['b_rating_6'] as String?,
      aRatingFrB: json['a_rating_fr_b'] as String?,
      aRatingFrL: json['a_rating_fr_l'] as String?,
      lFloorPlan: json['l_floor_plan'] as String?,
      lifeCycleFirstCut: json['life_cycle_first_cut'] as String?,
      heatMapFile: json['heat_map_file'] as String?,
      lifeCycleFinalCut: json['life_cycle_final_cut'] as String?,
      analyserRating: json['analyser_rating'] as String?,
      locationRating: json['location_rating'] as String?,
      lifeCycleFinalCutBy: json['life_cycle_final_cut_by'] as String?,
      lifeCycleFinalCutTime: json['life_cycle_final_cut_time'] as String?,
      analyserRatingBy: json['analyser_rating_by'] as String?,
      analyserRatingTime: json['analyser_rating_time'] as String?,
      locationRatingBy: json['location_rating_by'] as String?,
      locationRatingTime: json['location_rating_time'] as String?,
      heatMapUpdatedBy: json['heat_map_updated_by'] as String?,
      heatMapUpdatedTime: json['heat_map_updated_time'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ld_id': ldId,
      'l_id': lId,
      'l_addr_1': lAddr1,
      'l_addr_2': lAddr2,
      'l_landmark': lLandmark,
      'l_subcity': lSubcity,
      'l_city': lCity,
      'l_pincode': lPincode,
      'l_lat': lLat,
      'l_long': lLong,
      'l_other_details': lOtherDetails,
      'l_photo': lPhoto,
      'l_video': lVideo,
      'l_percentage': lPercentage,
      'l_percentage_analyser': lPercentageAnalyser,
      'b_rating_1': bRating1,
      'b_rating_2': bRating2,
      'b_rating_3': bRating3,
      'b_rating_4': bRating4,
      'b_rating_5': bRating5,
      'b_rating_6': bRating6,
      'a_rating_fr_b': aRatingFrB,
      'a_rating_fr_l': aRatingFrL,
      'l_floor_plan': lFloorPlan,
      'life_cycle_first_cut': lifeCycleFirstCut,
      'heat_map_file': heatMapFile,
      'life_cycle_final_cut': lifeCycleFinalCut,
      'analyser_rating': analyserRating,
      'location_rating': locationRating,
      'life_cycle_final_cut_by': lifeCycleFinalCutBy,
      'life_cycle_final_cut_time': lifeCycleFinalCutTime,
      'analyser_rating_by': analyserRatingBy,
      'analyser_rating_time': analyserRatingTime,
      'location_rating_by': locationRatingBy,
      'location_rating_time': locationRatingTime,
      'heat_map_updated_by': heatMapUpdatedBy,
      'heat_map_updated_time': heatMapUpdatedTime,
    };
  }
}
