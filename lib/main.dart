import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_value/shared_value.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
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
import 'package:wellness1/constraints/routes.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/signInScreen/sign_in.dart';
import 'constraints/theme.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Hive.initFlutter();

  Hive.registerAdapter(LocationForm1HiveModelAdapter());
  Hive.registerAdapter(UserDetailsHiveModelAdapter());
  Hive.registerAdapter(LocationStatusHiveModelAdapter());
  Hive.registerAdapter(LocationDetailsHiveModelAdapter());
  Hive.registerAdapter(AnalyserSurveyDetailsHiveModelAdapter());
  Hive.registerAdapter(BrokerSurveyDetailsHiveModelAdapter());
  Hive.registerAdapter(LocationForm2HiveModelAdapter());
  Hive.registerAdapter(ScheduleMeetingHiveModelAdapter());
  Hive.registerAdapter(UserLocationHiveModelAdapter());
  Hive.registerAdapter(VerifierResponseHiveModelAdapter());
  await Hive.openBox<LocationForm1HiveModel>('locationForm1ModelBox');
  await Hive.openBox<UserDetailsHiveModel>('userDetailsModelBox');
  await Hive.openBox<LocationStatusHiveModel>('locationStatusModelBox');
  await Hive.openBox<LocationDetailsHiveModel>('locationDetailsModelBox');
  await Hive.openBox<AnalyserSurveyDetailsHiveModel>('analyserSurveyDetailsModelBox');
  await Hive.openBox<BrokerSurveyDetailsHiveModel>('brokerSurveyDetailsModelBox');
  await Hive.openBox<LocationForm2HiveModel>('locationForm2ModelBox');
  await Hive.openBox<ScheduleMeetingHiveModel>('scheduleMeetingModelBox');
  await Hive.openBox<UserLocationHiveModel>('userLocationModelBox');
  await Hive.openBox<VerifierResponseHiveModel>('verifierResponseModelBox');

  await UserPreferences.init().then((value) {
    runApp(Provider<AppDatabase>(create: (context) => AppDatabase(), child: SharedValue.wrapApp(MyApp()), dispose: (context, db) => db.close()));
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) => AppDatabase(),
      child: GetMaterialApp(
        title: 'WF Lead App',
        theme: theme(),
        debugShowCheckedModeBanner: false,
        initialRoute: SignIn.routeName,
        routes: routes,
      ),
    );
  }
}
