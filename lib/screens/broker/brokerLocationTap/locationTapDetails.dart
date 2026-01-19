import 'dart:convert';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/lOI_check_model.dart';
import 'package:wellness1/model/survey_stats_model.dart';
import 'package:wellness1/model/sync_location_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/Approver/approver_open_location.dart';
import 'package:wellness1/screens/Verifier/VerifierTimeline/verifierTimeLine.dart';
import 'package:wellness1/screens/Verifier/verifierDashBoard/verifierDashboard.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/analyser/IntentForm/intent_form.dart';
import 'package:wellness1/screens/analyser/analyserDashboard/analyser_dashboard.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/screens/broker/analyserDataDetails/analyser_data_details.dart';
import 'package:wellness1/screens/broker/analyserDataDetails/data_sutram_data.dart';
import 'package:wellness1/screens/broker/brokerDataDetails/brokerDataDetails.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/broker/brokerShowLocation/brokerShowLocation.dart';
import 'package:wellness1/screens/broker/verifierDataDetails/verifier_data_details.dart';
import 'package:wellness1/screens/invitee/inviteeScreen.dart';
import 'package:wellness1/services/form1services.dart';
import '../../../Hive/HiveDao/analyser_survey_details_hive_dao.dart';
import '../../../Hive/HiveDao/broker_survey_details_hive_dao.dart';
import '../../../Hive/HiveDao/location_details_hive_dao.dart';
import '../../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../../Hive/HiveDao/schedule_meeting_hive_dao.dart';
import '../../../Hive/hiveModel/location_details_hive_model.dart';
import '../../../Hive/hiveModel/location_status_hive_model.dart';
import '../../../Hive/hiveModel/schedule_meeting_hive_model.dart';

class LocationTapDetails extends StatefulWidget {
  const LocationTapDetails({Key? key}) : super(key: key);

  @override
  _LocationTapDetailsState createState() => _LocationTapDetailsState();
}

class _LocationTapDetailsState extends State<LocationTapDetails> {
  String id = Get.arguments[0]??"";
  String code = Get.arguments[1]??"";
  int rejectedLocation = Get.arguments[2]??0;
  LocationDetailsHiveDao? locationDetailsHiveDao;
  LocationStatusHiveDao? locationStatusHiveDao;
  ScheduleMeetingHiveDao? scheduleMeetingHiveDao;
  BrokerSurveyDetailsHiveDao? brokerSurveyHiveDao;
  AnalyserSurveyDetailsHiveDao? analyserSurveyDetailsHiveDao;
  List<LocationDetailsHiveModel> list = [];
  List<LocationStatusHiveModel> locationStatusHiveModelList = [];
  List<LocationStatusHiveModel> allLocationStatusHiveModelList = [];
  String cameFrom = "ViewOnMap";
  String cameFromMain = Get.arguments[3]??"";
  String showDetails = Get.arguments[4]??"";
  TextEditingController remarkController = TextEditingController();
  List<String> lists = [];
  DateTime pickedDate = DateTime.now();
  TextEditingController locationNameController = TextEditingController();
  TextEditingController address1Controller = TextEditingController();
  TextEditingController address2Controller = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController subCityController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  bool inProcess = false;
  bool details=false;
  LoIcheckModel? loIcheckModel;


  @override
  void initState() {
    details = true;
    locationDetailsHiveDao = LocationDetailsHiveDao();
    locationStatusHiveDao = LocationStatusHiveDao();
    scheduleMeetingHiveDao = ScheduleMeetingHiveDao();
    brokerSurveyHiveDao = BrokerSurveyDetailsHiveDao();
    analyserSurveyDetailsHiveDao = AnalyserSurveyDetailsHiveDao();
    fetchDetails();
    super.initState();
  }

  void fetchDetails() async {
    var allLocation = locationDetailsHiveDao?.getSelectedLocationDetail(id);
    var locationStatus = locationStatusHiveDao?.getSelectedLocationStatus(id);
    var allLocationStatus = locationStatusHiveDao?.getAllLocationStatus();
    allLocationStatusHiveModelList = allLocationStatus??[];
    list = allLocation??[];
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;
    locationStatusHiveModelList = locationStatus??[];
    details = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: buildAppBar(),
            body: body()));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      leading: GestureDetector(
          onTap: () {
            Get.back(result: true);
          },
          child: Icon(
            Icons.arrow_back,
            color: Colors.white,
          )),
      title: Text(
        "WF Lead App",
        style: TextStyle(
          /*shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 20.0,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: Center(
              child: GestureDetector(
            onTap: () {
              Get.to(BrokerShowLocation(), arguments: [
                double.parse(list[0].lLat??'2.0987'),
                double.parse(list[0].lLong??'8.978'),
                null,
                cameFrom
              ]);
            },
            child: Text(
              "View on Map",
              style: TextStyle(
                /*shadows: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],*/
                color: Colors.white,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          )),
        )
      ],
    );
  }

  Widget body() {
    return Container(
        width: MediaQuery.of(context).size.width * 1,
        height: MediaQuery.of(context).size.height * 1,
        color: Colors.white30,
        //decoration: boxDecoration(0.0),
        child: !details
            ? SingleChildScrollView(child: buildScreen())
            : Center(
                child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.0,
              )));
  }

  Widget buildScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10,
        ),

        Align(
          alignment: Alignment.topRight,
          child: Container(
            margin: EdgeInsets.only(left: 15),

            height: 50,
            // decoration: BoxDecoration(
            //     image: DecorationImage(
            //         image: AssetImage('assets/background.png'),
            //         fit: BoxFit.cover),
            //     color: Colors.green,
            //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                code,
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 20.0,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(10),
          // decoration: BoxDecoration(
          //     image: DecorationImage(
          //         image: AssetImage('assets/background10.png'),
          //         fit: BoxFit.cover),
          //     color: Color(),
          //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: Row(
            children: [
              Icon(
                Icons.location_on,
                size: 30,
                color: Colors.red,
              ),
              SizedBox(
                width: 10.0,
              ),
              Flexible(
                child: Text(
                  fetchText(),
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.greenAccent.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.blue,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w500,
                    fontSize: 17.0,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              cameFromMain == "Analyser"
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        child: Icon(
                          Icons.edit,
                          size: 30,
                          color: Colors.red,
                        ),
                        onTap: () {
                          _displayEditDialog(context);
                        },
                      ),
                    )
                  : Container()
            ],
          ),
        ),
        FadeAnimation(
            0.2,
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: TextButton(
                onPressed: () {
                  print("id :$id");
                  print("something :$cameFromMain");
                  Get.to(BrokerData(), arguments: [id, cameFromMain]);
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 1,
                  height: 70,
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.all(Radius.circular(15.0))),
                  child: Center(
                    child: Text(
                      "Broker Data",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.white,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 30.0,
                      ),
                    ),
                  ),
                ),
              ),
            )),
        SizedBox(
          height: 2,
        ),
        FadeAnimation(
            0.3,
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: TextButton(
                onPressed: () {
                  Get.to(AnalyserDataDetails(), arguments: [id, lists[1]]);
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 1,
                  height: 70,
                  decoration: BoxDecoration(
                      // image: DecorationImage(
                      //     image: AssetImage('assets/background10.png'),
                      //     fit: BoxFit.cover),
                      color: Colors.red,
                      borderRadius: BorderRadius.all(Radius.circular(15.0))),
                  child: Center(
                    child: Text(
                      "Analyser Data",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.white,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 30.0,
                      ),
                    ),
                  ),
                ),
              ),
            )),
        SizedBox(
          height: 2,
        ),
        FadeAnimation(
            0.4,
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: TextButton(
                onPressed: () {
                  Get.to(VerifierDataDetails(), arguments: [id, lists[1]]);
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 1,
                  height: 70,
                  decoration: BoxDecoration(
                      // image: DecorationImage(
                      //     image: AssetImage('assets/background10.png'),
                      //     fit: BoxFit.cover),
                      color: Colors.pink.shade700,
                      borderRadius: BorderRadius.all(Radius.circular(15.0))),
                  child: Center(
                    child: Text(
                      "Verifier Data",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.white,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 30.0,
                      ),
                    ),
                  ),
                ),
              ),
            )),
        SizedBox(
          height: 5,
        ),
        cameFromMain != "Broker"
            ? FadeAnimation(
            0.4,
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: TextButton(
                onPressed: () {
                  print("lat  ${list[0].lLat}");
                  print("log  ${list[0].lLong}");
                  Get.to(DataSutramData(), arguments: [list[0].lLat, list[0].lLong]);
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 1,
                  height: 70,
                  decoration: BoxDecoration(
                    // image: DecorationImage(
                    //     image: AssetImage('assets/background10.png'),
                    //     fit: BoxFit.cover),
                      color: Color(0xFFEA7A25),
                      borderRadius:
                      BorderRadius.all(Radius.circular(15.0))),
                  child: Center(
                    child: Text(
                      "DataSutram Data",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.white,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 30.0,
                      ),
                    ),
                  ),
                ),
              ),
            ))
            : Container(),
        SizedBox(
          height: 5,
        ),
        locationStatusHiveModelList[0].lHotColdMaybe == "1" &&
                cameFromMain == "Analyser"
            ? FadeAnimation(
                0.4,
                Padding(
                  padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                  child: TextButton(
                    onPressed: () {
                      Get.to(IntentFormScreen(), arguments: [id, lists[1],lists[3]]);
                      // checkLOIForm(id);

                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 1,
                      height: 70,
                      decoration: BoxDecoration(
                          // image: DecorationImage(
                          //     image: AssetImage('assets/background10.png'),
                          //     fit: BoxFit.cover),
                          color: Color(0xff123456),
                          borderRadius:
                              BorderRadius.all(Radius.circular(15.0))),
                      child: Center(
                        child: Text(
                          "Letter Of Intent",
                          style: TextStyle(
                            shadows: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.7),
                                  blurRadius: 10.0,
                                  spreadRadius: 2.0)
                            ],
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w800,
                            fontSize: 30.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ))
            : Container(),
        SizedBox(
          height: 5,
        ),
        locationStatusHiveModelList[0].lHotColdMaybe == "1"
            ? buildTimelineButton()
            : Container(),

        // Divider(
        //   thickness: 2,
        //   color: Colors.black,
        // ),
        SizedBox(
          height: 25,
        ),
        rejectedLocation == 1 ? buildRejectedView() : Container(),
        cameFromMain == "Analyser" && showDetails == "New Location"
            ? buildBottomButtons()
            : Container(),
        cameFromMain == "Verifier" && showDetails == "New Location"
            ? buildBottomButtons()
            : Container(),
        cameFromMain == "Analyser" && showDetails == "Up Location"
            ? buildBottomButtonsUpcoming()
            : Container(),
        cameFromMain == "Verifier" && showDetails == "Up Location"
            ? buildBottomButtonsVerifierUpComing()
            : Container(),
        cameFromMain == "Broker" && showDetails == "Pen Location"
            ? buildBottomButtonsBrokerPen()
            : Container(),
        cameFromMain == "Verifier" && showDetails == "App Location"
            ? buildApprovedView()
            : Container(),
        cameFromMain == "Approver" && showDetails == "Location"
            ? buildOpenLocationForApprover()
            : Container(),
        cameFromMain == "Approver" && showDetails == "Maybe Location"
            ? buildOpenLocationForApprover()
            : Container()
      ],
    );
  }
  void checkLOIForm(String locationId) async {
    var responseResult = LoIcheckModel();
    var response =
    await FormServices.checkLOI(locationId);
    print("responseee $response");
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    print(jsonMap);
    responseResult = LoIcheckModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      print(response.body);
      // answerStore.clear();
      loIcheckModel = responseResult;
      if (responseResult.msg == 'FAIL') {
        Get.to(IntentFormScreen(), arguments: [id, lists[1],lists[3]]);
      } else {
        var snackBar = SnackBar(
          content: Text("LOI Already Submitted"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

  }


  buildOpenLocationForApprover() {
    return GestureDetector(
      onTap: () {
        Get.to(ApproverOpenLocationScreen(), arguments: [id, lists[1]]);
      },
      child: Container(
        height: 50,
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.6),
                  blurRadius: 10.0,
                  spreadRadius: 4.0)
            ],
            color: Colors.white,
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Center(
          child: Text(
            "Open Location",
            style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 17.0),
          ),
        ),
      ),
    );
  }

  Widget buildBottomButtonsBrokerPen() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              acceptReject(id, "0");
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.red.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Reject",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 30.0,
          ),
          GestureDetector(
            onTap: () {
              acceptReject(id, "1");
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.green,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Accept",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              showAlertDialog(context);
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.red.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Close",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 30.0,
          ),
          GestureDetector(
            onTap: () {
              showCalendarDialog(context);
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.green.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Book Site Visit",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomButtonsVerifierUpComing() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              showAlertDialog(context);
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.red.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Close",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 30.0,
          ),
          GestureDetector(
            onTap: () {
              Get.to(VerifierDashboard(), arguments: [id]);
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width * 0.40,
              decoration: BoxDecoration(
                  color: Colors.green.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Open Location",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomButtonsUpcoming() {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 15.0),
      child: Row(
        children: [
          GestureDetector(
              onTap: () {
                showAlertDialog(context);
              },
              child: Container(
                height: 50,
                width: 95,
                decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.all(Radius.circular(15.0))),
                child: Center(
                  child: Text(
                    "Close",
                    style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: Colors.white,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 18.0,
                    ),
                  ),
                ),
              )),
          SizedBox(
            width: 10.0,
          ),
          GestureDetector(
              onTap: () {
                showCalendarDialog(context);
              },
              child: Container(
                height: 50,
                width: 120,
                decoration: BoxDecoration(
                    color: Colors.orange.shade400,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.all(Radius.circular(15.0))),
                child: Center(
                  child: Text(
                    "Reschedule",
                    style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: Colors.white,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 18.0,
                    ),
                  ),
                ),
              )),
          SizedBox(
            width: 10.0,
          ),
          GestureDetector(
            onTap: () {
              Get.to(AnalyserDashboard(), arguments: [id]??0);
            },
            child: Container(
              height: 50,
              width: 95,
              decoration: BoxDecoration(
                  color: Colors.green.shade400,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Center(
                child: Text(
                  "Open",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showBookAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: 210,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(15.0))),
            // decoration: boxDecoration(10.0),
            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 15.0,
                  ),
                  Text(
                    "Book This Location",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0),
                  ),
                  Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          GestureDetector(
                              onTap: () {},
                              child: Icon(Icons.calendar_today_sharp,
                                  color: Colors.red, size: 50.0)),
                          SizedBox(
                            height: 2,
                          ),
                          Text(
                              "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}",
                              style: TextStyle(color: Colors.black))
                        ],
                      ),
                      Column(
                        children: [
                          GestureDetector(
                              onTap: () {},
                              child: Icon(Icons.timer,
                                  color: Colors.red, size: 50.0)),
                          SizedBox(
                            height: 2,
                          ),
                          Text("${pickedDate.hour}:${pickedDate.minute}",
                              style: TextStyle(color: Colors.black))
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.to(InviteeScreen(),
                              arguments: [pickedDate, id, lists[0], lists[1]]);
                        },
                        child: Container(
                          width: 100.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                              color: Colors.greenAccent,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.0))),
                          child: Center(
                              child: Text("Ok",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black))),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future showCalendarDialog(BuildContext context) async {
    final date = await showDate(context);
    final time = await showTime(context);
    if (date == null) return;
    if (time == null) return;
    pickedDate =
        DateTime(date.year, date.month, date.day, time.hour, time.minute);

    showBookAlertDialog(context);
  }

  Future<DateTime> showDate(BuildContext context) async {
    final date = await showDatePicker(
        context: (context),
        initialDate: DateTime.now(),
        firstDate: DateTime(DateTime.now().year),
        lastDate: DateTime(DateTime.now().year + 5));

    return date ?? DateTime.now();
  }

  Future<TimeOfDay> showTime(BuildContext context) async {
    final time =
        await showTimePicker(context: (context), initialTime: TimeOfDay.now());

    return time ?? TimeOfDay.now();
  }

  void showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 190,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 15.0,
                  ),
                  Text(
                    "Close This Location",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0),
                  ),
                  Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  TextField(
                    controller: remarkController,
                    decoration: InputDecoration(
                      hintText: "Remark",
                      hintStyle: TextStyle(color: Colors.black),
                    ),
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          width: 100.0,
                          height: 40.0,
                          color: Colors.red,
                          child: Center(
                              child: Text(
                            "Cancel",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          )),
                        ),
                      ),
                      SizedBox(
                        width: 10.0,
                      ),
                      InkWell(
                        onTap: () {
                          if (remarkController.text == "") {
                            var snackBar = SnackBar(
                                content: Text("Please fill the remark field"),
                                duration: Duration(seconds: 1));
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          } else {
                            if (cameFromMain == "Verifier") {
                              locationStageChangeForVerifier(
                                  "NF", "NF", "NF", "0", remarkController.text);
                            } else {
                              locationStageChange(
                                  "NF", "NF", "0", "NF", remarkController.text);
                            }
                          }
                        },
                        child: Container(
                          width: 100.0,
                          height: 40.0,
                          color: Colors.green,
                          child: Center(
                              child: Text(
                            "Yes",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          )),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildTimelineButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),

            child: Text('VIEW TIMELINE'),
            onPressed: () {
              Get.to(TimeLineView(), arguments: [id]);
            }),
      ],
    );
  }

  buildDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
              height: 100,
              color: Colors.white70,
              child: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.only(top: 15.0, left: 20.0, right: 15.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Flexible(
                              child: Text(
                                'Sending Data to server',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'Please Wait..',
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )),
        );
      },
    );
  }

  void locationStageChangeForVerifier(String selectedDate, String selectedTime,
      String invitees, String action, String remark) async {
    var response = await FormServices.bookMeetingVerifier(
        id, lists[0], selectedDate, selectedTime, invitees, action, remark);
    if(response.statusCode == 200){
    Get.offAll(VerifierHome());
    }else{
      Get.back();
    }
  }

  void locationStageChange(String selectedDate, String selectedTime,
      String reschedule, String invitees, String remark) async {
    var response = await FormServices.bookMeetingAnalyser(
        id, lists[0], selectedDate, selectedTime, reschedule, invitees, remark);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      var jsonMap = json.decode(jsonString);
      var responseMessage = jsonMap['msg'];
      var responseData = jsonMap['data'];
      var responseLocation = responseData[0]['locations'];
      var responseSchedule = responseData[0]['schedule_meeting'];
      final locationStatusBox = Boxes.getLocationStatus();
      final scheduleMeetingBox = Boxes.getScheduleMeeting();
      final location = LocationStatusHiveModel.fromJson(responseLocation);
      locationStatusBox.add(location);

      if (!(responseSchedule.length > 0) && responseSchedule != null) {
        for (int i = 0; i < responseSchedule.length; i++) {
          final schedule = ScheduleMeetingHiveModel.fromJson(responseSchedule[i]);
          scheduleMeetingBox.add(schedule);
        }
      }
      if (responseMessage == "Already Closed") {
        var snackBar = SnackBar(
          content: Text("Location is already closed by someone"),
          duration: Duration(seconds: 1),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else {
        var snackBar = SnackBar(
          content: Text("Location closed"),
          duration: Duration(seconds: 1),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
      Get.offAll(AnalyserHome());
    }
  }

  String fetchText() {
    return (list[0].lAddr1??"") +
        ", " +
        (list[0].lAddr2??'') +
        ", " +
       ( list[0].lLandmark??"") +
        ", " +
        (list[0].lSubcity??"") +
        ", " +
        (list[0].lCity??"") +
        ", " +
        (list[0].lPincode??"");
  }

  Widget buildApprovedView() {
    return Padding(
      padding: const EdgeInsets.only(left: 13.0, right: 13.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Approved Location",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
          SizedBox(
            height: 7,
          ),
          Text(
            "* Reason for Approved Location: ${locationStatusHiveModelList[0].lHotReason}",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
          SizedBox(
            height: 7,
          ),
          Text(
            "* Score for Approved Location: ${locationStatusHiveModelList[0].lHotScore}",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRejectedView() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Rejected Location",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
          SizedBox(
            height: 2,
          ),
          Text(
            "* Reason for Rejected Location: ${locationStatusHiveModelList[0].lColdReason}",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
          SizedBox(
            height: 2,
          ),
          Text(
            "* Score for Rejected Location: ${locationStatusHiveModelList[0].lColdScore}",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
        ],
      ),
    );
  }

  update(BuildContext context) async {
    // buildDialog(context);
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data',
        title: "Please Wait....");
    if (locationNameController.text == "") {
      var snackBar = SnackBar(
        content: Text("Location name not given"),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    else if (address1Controller.text == "") {
      var snackBar = SnackBar(
        content: Text("Enter address line 1."),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    else if (address2Controller.text == "") {
      var snackBar = SnackBar(
        content: Text("Enter address line 2."),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (landmarkController.text == "") {
      var snackBar = SnackBar(
        content: Text("Landmark name not given"),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (subCityController.text == "") {
      var snackBar = SnackBar(
        content: Text("Sub city name not given"),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (cityController.text == "") {
      var snackBar = SnackBar(
        content: Text("City name not given"),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (pinCodeController.text == "") {
      var snackBar = SnackBar(
        content: Text("Pincode not given"),
        duration: Duration(seconds: 1),
      );
      this.setState(() {
        inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      // _inProcess = true;
      //  buildDialog(context);
      var response = await FormServices.updateLocation(
          lists[0],
          id,
          locationNameController.text,
          address1Controller.text,
          address2Controller.text,
          landmarkController.text,
          subCityController.text,
          cityController.text,
          pinCodeController.text);
      if (response.body != null) {
        var snackBar = SnackBar(
          content: Text("Location Updated Successfully"),
          duration: Duration(seconds: 3),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        List<SurveyStats> surveyStats = [];
        for (int i = 0; i < allLocationStatusHiveModelList.length; i++) {
          var broker = brokerSurveyHiveDao?.getSelectedSurveyDetail(allLocationStatusHiveModelList[i].lId??"0");
          var analyser =  analyserSurveyDetailsHiveDao?.getSelectedSurveyDetail(allLocationStatusHiveModelList[i].lId??"0");

          SurveyStats survey = SurveyStats(locationId:allLocationStatusHiveModelList[i].lId,brokerSurvey: (broker?.length??0)>0?true:false,
          analyserSurvey: (analyser?.length??0)>0?true:false
          );
          // survey.locationId = allLocationStatusHiveModelList[i].lId;
          // if (broker.length > 0) {
          //   survey.brokerSurvey = true;
          // } else {
          //   survey.brokerSurvey = false;
          // }
          // if (analyser.length > 0) {
          //   survey.analyserSurvey = true;
          // } else {
          //   survey.analyserSurvey = false;
          // }
          surveyStats.add(survey);
        }
        var response = await FormServices.getAllLocation(
            lists[0], lists[1], "", "0", surveyStats.toString());
        checkResponse(response);
      }else{
        Get.back();
      }
    }
  }

  checkResponse(var response) async {
    final locationStatusBox = Boxes.getLocationStatus();
    final locationDetailBox = Boxes.getLocationDetails();

    await locationStatusBox.clear();
    await locationDetailBox.clear();

    var jsonString, jsonMap;
    var responseMessage, responseLocation;
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
    }
    responseMessage = jsonMap['msg'];
    Get.back();
    if (responseMessage == "SUCCESS") {
      responseLocation = SyncLocation.fromJson(jsonMap);

      for (int i = 0; i < responseLocation.locationMaster.length; i++) {
        final location = LocationStatusHiveModel.fromJson(responseLocation.locationMaster[i]);
        locationStatusBox.add(location);
      }

      for (int i = 0; i < responseLocation.locationDetails.length; i++) {
        final location = LocationDetailsHiveModel.fromJson(responseLocation.locationDetails[i]);
        locationDetailBox.add(location);
      }
        fetchDetails();
      inProcess = false;
      setState(() {});
      print(list[0]);
    }
    Get.back();
  }

  _displayEditDialog(BuildContext context) async {
    locationNameController.text = locationStatusHiveModelList[0].lName??'';
    address1Controller.text = list[0].lAddr1??'';
    address2Controller.text = list[0].lAddr2??'';
    landmarkController.text = list[0].lLandmark??'';
    subCityController.text = list[0].lSubcity??'';
    cityController.text = list[0].lCity??'';
    pinCodeController.text = list[0].lPincode??'';
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Update Location'),
            content: Container(
              width: 200,
              child: ListView(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: locationNameController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'LocationName',
                          border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: address1Controller,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'Address1', border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: address2Controller,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'Address2', border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: landmarkController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'Landmark', border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: subCityController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'Sub City', border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: cityController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                          labelText: 'City', border: OutlineInputBorder())),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                      controller: pinCodeController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          labelText: 'PinCode', border: OutlineInputBorder())),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                  child: new Text('Cancel'),
                  onPressed: () {
                    Get.back();
                  }),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: new Text('Update'),
                  onPressed: () {
                    update(context);
                  })
            ],
          );
        });
  }

  void acceptReject(String id, String status) async {
    // buildDialog(context);
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data to Server',
        title: "Please Wait....");
    var response =
        await FormServices.setAcceptReject(id, status, lists[2], lists[0]);

    if (response.statusCode == 200) {
      Get.to(BrokerHome());
      var jsonString = response.body;
      print(jsonString);
      var jsonMap = json.decode(jsonString);
      var responseMessage = jsonMap['msg'];
      if (responseMessage != "FAIL") {
        var responseData = jsonMap['data'];
        var responseLocation = responseData['locations'];
        var responseSchedule = responseData['schedule_meeting'];
        final locationStatusBox = Boxes.getLocationStatus();
        final scheduleMeetingBox = Boxes.getScheduleMeeting();
        final location = LocationStatusHiveModel.fromJson(responseLocation);
        locationStatusBox.add(location);
        if (responseSchedule.length > 0) {
          final schedule = ScheduleMeetingHiveModel.fromJson(responseSchedule[0]);
          scheduleMeetingBox.add(schedule);
        }
        var snackBar = SnackBar(
          content: Text("Data Sent to Server"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        Get.to(BrokerHome());
      }
    } else {
      var snackBar = SnackBar(
        content: Text("Something Went Wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.to(BrokerHome());
    }
  }
}
