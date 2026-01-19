import 'dart:convert';

String offlineBrokerLocationToString(OfflineBrokerLocationModel data) => json.encode(data.toJson());

class OfflineBrokerLocationModel {
  String? l_id;
  String? l_name;
  String? l_loc_broker;
  String? r_id;
  String? sr_id;
  String? l_addr_1;
  String? l_addr_2;
  String? l_landmark;
  String? l_subcity;
  String? l_city;
  String? l_pincode;
  String? l_lat;
  String? l_long;
  String? l_other_details;
  String? l_photo;
  String? l_percentage; //percentage based of location survey
  String? broker_survey; //broker survey json
  String? b_rating_1; //Rate this Location (based on Business Potential)
  String? b_rating_2; //Good Foot fall in front of the shop
  String? b_rating_3; //HIG
  String? b_rating_4; //MIG
  String? b_rating_5; //LIG
  String? b_rating_6; //Good number of doctors available
  String? l_created_by;
  String? l_floor_plan;

  // Getters and Setters
  String? get lId => l_id;
  set lId(String? lId) => l_id = lId;

  String? get lName => l_name;
  set lName(String? name) => l_name = name;

  String? get lLocBroker => l_loc_broker;
  set lLocBroker(String? lLocBroker) => l_loc_broker = lLocBroker;

  String? get rId => r_id;
  set rId(String? id) => r_id = id;

  String? get srId => sr_id;
  set srId(String? id) => sr_id = id;

  String? get lAddr1 => l_addr_1;
  set lAddr1(String? addr) => l_addr_1 = addr;

  String? get lAddr2 => l_addr_2;
  set lAddr2(String? addr) => l_addr_2 = addr;

  String? get lLandmark => l_landmark;
  set lLandMark(String? landMark) => l_landmark = landMark;

  String? get subCity => l_subcity;
  set subCity(String? subCity) => l_subcity = subCity;

  String? get city => l_city;
  set city(String? city) => l_city = city;

  String? get pinCode => l_pincode;
  set pinCode(String? code) => l_pincode = code;

  String? get lat => l_lat;
  set lat(String? lat) => l_lat = lat;

  String? get long => l_long;
  set long(String? long) => l_long = long;

  String? get otherDetails => l_other_details;
  set otherDetails(String? otherDetails) => l_other_details = otherDetails;

  String? get photo => l_photo;
  set photo(String? photo) => l_photo = photo;

  String? get percentage => l_percentage;
  set percentage(String? per) => l_percentage = per;

  String? get brokerSurvey => broker_survey;
  set brokerSurvey(String? survey) => broker_survey = survey;

  String? get bRating1 => b_rating_1;
  set bRating1(String? rating) => b_rating_1 = rating;

  String? get bRating2 => b_rating_2;
  set bRating2(String? rating) => b_rating_2 = rating;

  String? get bRating3 => b_rating_3;
  set bRating3(String? rating) => b_rating_3 = rating;

  String? get bRating4 => b_rating_4;
  set bRating4(String? rating) => b_rating_4 = rating;

  String? get bRating5 => b_rating_5;
  set bRating5(String? rating) => b_rating_5 = rating;

  String? get bRating6 => b_rating_6;
  set bRating6(String? rating) => b_rating_6 = rating;

  String? get createdBy => l_created_by;
  set createdBy(String? createdBy) => l_created_by = createdBy;

  String? get floorPlan => l_floor_plan;
  set floorPlan(String? plan) => l_floor_plan = plan;

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    "l_id": l_id,
    "l_name": l_name,
    "l_loc_broker": l_loc_broker,
    "r_id": r_id,
    "sr_id": sr_id,
    "l_addr_1": l_addr_1,
    "l_addr_2": l_addr_2,
    "l_landmark": l_landmark,
    "l_subcity": l_subcity,
    "l_city": l_city,
    "l_pincode": l_pincode,
    "l_lat": l_lat,
    "l_long": l_long,
    "l_other_details": l_other_details,
    "l_photo": l_photo,
    "l_percentage": l_percentage,
    "broker_survey": broker_survey,
    "b_rating_1": b_rating_1,
    "b_rating_2": b_rating_2,
    "b_rating_3": b_rating_3,
    "b_rating_4": b_rating_4,
    "b_rating_5": b_rating_5,
    "b_rating_6": b_rating_6,
    "l_created_by": l_created_by,
    "l_floor_plan": l_floor_plan,
  };
}
