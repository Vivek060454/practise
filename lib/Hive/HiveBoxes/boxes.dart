import 'package:hive_flutter/hive_flutter.dart';
import 'package:wellness1/Hive/hiveModel/analyser_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/broker_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form2_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/schedule_meeting_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_location_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/verifier_response_hive_model.dart';

class Boxes{
  static Box<LocationForm1HiveModel> getForm1() =>
      Hive.box<LocationForm1HiveModel>("locationForm1ModelBox");

  static Box<UserDetailsHiveModel> getDetails() =>
      Hive.box<UserDetailsHiveModel>('userDetailsModelBox');

  static Box<LocationStatusHiveModel> getLocationStatus() =>
      Hive.box<LocationStatusHiveModel>('locationStatusModelBox');

  static Box<LocationDetailsHiveModel> getLocationDetails() =>
      Hive.box<LocationDetailsHiveModel>('locationDetailsModelBox');

  static Box<AnalyserSurveyDetailsHiveModel> getAnalyserSurveyDetails() =>
      Hive.box<AnalyserSurveyDetailsHiveModel>('analyserSurveyDetailsModelBox');

  static Box<BrokerSurveyDetailsHiveModel> getBrokerSurveyDetails() =>
      Hive.box<BrokerSurveyDetailsHiveModel>('brokerSurveyDetailsModelBox');

  static Box<LocationForm2HiveModel> getLocationForm2() =>
      Hive.box<LocationForm2HiveModel>('locationForm2ModelBox');

  static Box<ScheduleMeetingHiveModel> getScheduleMeeting() =>
      Hive.box<ScheduleMeetingHiveModel>('scheduleMeetingModelBox');

  static Box<UserLocationHiveModel> getUserLocation() =>
      Hive.box<UserLocationHiveModel>('userLocationModelBox');

  static Box<VerifierResponseHiveModel> getVerifierResponse() =>
      Hive.box<VerifierResponseHiveModel>('verifierResponseModelBox');
}