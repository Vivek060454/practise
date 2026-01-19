import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AnalyserSurveyDB/analyser_survey_details.dart';
import 'package:wellness1/Database/AnalyserSurveyDB/analyser_survey_details_dao.dart';
import 'package:wellness1/Database/BrokerSurveyDB/broker_survey_details.dart';
import 'package:wellness1/Database/BrokerSurveyDB/broker_survey_details_dao.dart';
import 'package:wellness1/Database/LocationDetailsDB/location_details.dart';
import 'package:wellness1/Database/LocationDetailsDB/location_details_dao.dart';
import 'package:wellness1/Database/LocationForm1Response/location_form1_response.dart';
import 'package:wellness1/Database/LocationForm1Response/location_form1_response_dao.dart';
import 'package:wellness1/Database/LocationForm2Response/location_form2_response.dart';
import 'package:wellness1/Database/LocationForm2Response/location_form2_response_dao.dart';
import 'package:wellness1/Database/LocationStatusDB/location_status.dart';
import 'package:wellness1/Database/LocationStatusDB/location_status_dao.dart';
import 'package:wellness1/Database/ScheduleMeetingDB/schedule_meeting.dart';
import 'package:wellness1/Database/ScheduleMeetingDB/schedule_meeting_dao.dart';
import 'package:wellness1/Database/UserDetailsDB/user_details.dart';
import 'package:wellness1/Database/UserDetailsDB/user_details_dao.dart';
import 'package:wellness1/Database/UserLocationDB/user_location.dart';
import 'package:wellness1/Database/UserLocationDB/user_location_dao.dart';
import 'package:wellness1/Database/VerifierResponseDB/verifier_response.dart';
import 'package:wellness1/Database/VerifierResponseDB/verifier_response_dao.dart';

part 'app_database.g.dart';

@UseMoor(tables: [UserLocationModels, LocationStatusModels, LocationDetailModels,
  UserDetailsModels, LocationForm1ResponseModels, LocationForm2ResponseModels,
  VerifierResponseModels, ScheduleMeetingModels, BrokerSurveyModels, AnalyserSurveyModels],
    daos: [UserLocationsDao, LocationStatusDao, LocationDetailsDao, UserDetailsDao,
      LocationForm1ResponseDao, LocationForm2ResponseDao, VerifierResponseDao,
    ScheduleMeetingDao, BrokerSurveyDao, AnalyserSurveyDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase():super(FlutterQueryExecutor.inDatabaseFolder(path: 'db.sqlite37',logStatements: true));
  @override
  int get schemaVersion => 1;
}