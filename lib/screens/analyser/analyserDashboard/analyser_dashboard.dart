import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/HiveDao/location_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_status_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/question_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/analyser/analyserDashboard/analyser_video_screen.dart';
import 'package:wellness1/screens/analyser/analyserDashboard/from2SWOTScreen.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/screens/broker/brokerFormCheckList/brokerFormDetails.dart';
import 'package:wellness1/screens/broker/brokerPdfDetails/brokerPdfDetails.dart';
import 'package:wellness1/screens/broker/brokerSurveyDetails/brokerSureyDetails.dart';
import 'package:wellness1/services/form1services.dart';

class AnalyserDashboard extends StatefulWidget {
  const AnalyserDashboard({ super.key});

  @override
  _AnalyserDashboardState createState() => _AnalyserDashboardState();
}

class _AnalyserDashboardState extends State<AnalyserDashboard> {
  String id = Get.arguments[0]??"";
  LocationDetailsHiveDao? locationDetailsDao;
  LocationStatusHiveDao? locationStatusDao;
  List<LocationDetailsHiveModel> list = [];
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<String> lists = [];
  bool _inProcess =false;
  var jsonMap;
  String siteStatus = "status";
  String form1Status = "status";
  String form2Status = "status";
  String lifeCycleStatus = "status";
  String videoStatus = "status";
  bool visual = true;
  TextEditingController locationNameChangeController = TextEditingController();
  var jsonString, jsonMapr;
  var responseResult = QuestionModel();
  List<Datum> questionModelList = [];
  String? locationName;
  bool result = false;

  @override
  void initState() {
    locationDetailsDao =LocationDetailsHiveDao();
    locationStatusDao =LocationStatusHiveDao();
    fetchDetails();
    super.initState();
  }

  void fetchDetails() async {
    _inProcess = true;
    var allLocation = locationDetailsDao?.getSelectedLocationDetail(id);
    var locationStatus = locationStatusDao?.getSelectedLocationStatus(id);
    var allLocationStatus = locationStatusDao?.getAllLocationStatus();
    locationStatusModelList = allLocationStatus??[];
    list = allLocation ??[];
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;
    locationStatusModelList = locationStatus??[];
    fetchApiCall();
  }

  void fetchApiCall() async {
    var response =
        await FormServices.getAnalyserDashboard(id, lists[0], list[0].ldId??'');
    // print(lists[0]);
    // print(list[0].ldId);
    var jsonString = response.body;
    jsonMap = jsonDecode(jsonString);

    if (jsonMap['success']['survery_filled'] == "no") {
      siteStatus = "pending";
    } else {
      siteStatus = "submitted";
    }
    if (jsonMap['success']['form_1_response'] == "no") {
      form1Status = "pending";
    } else {
      form1Status = "submitted";
    }

    if (jsonMap['success']['form_2_response'] == "no") {
      form2Status = "pending";
    } else {
      form2Status = "submitted";
    }

    if (jsonMap['success']['lifecycle_first_cut'] == "no") {
      lifeCycleStatus = "pending";
    } else {
      lifeCycleStatus = "submitted";
    }

    if (jsonMap['success']['change_name_flag'] == "no") {
      visual = false;
    } else {
      visual = true;
    }
    if (jsonMap['success']['analyser_video'] == "no") {
      videoStatus = "pending";
    } else {
      videoStatus = "submitted";
    }
    locationName = locationStatusModelList[0].lName;
    _inProcess = false;
    checkAnalyserDashboard(jsonMap);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context),
      body: SizedBox(
        width: MediaQuery.of(context).size.width * 1,
        height: MediaQuery.of(context).size.height * 1,
        child: _inProcess
            ? Center(
                child: CircularProgressIndicator(color: Colors.black),
              )
            : SingleChildScrollView(child: buildScreen()),
      ),
    );
  }

  Widget buildScreen() {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10.0,
          ),
          FadeAnimation(
            0.1,
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            "Location: $locationName",
                            style: TextStyle(
                              shadows: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.9),
                                    blurRadius: 10.0,
                                    spreadRadius: 0.1)
                              ],
                              color: Colors.white,
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w500,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        visual
                            ? GestureDetector(
                                onTap: () {
                                  _displayChangeNameDialog(context);
                                },
                                child: Text(
                                  "Change",
                                  style: TextStyle(
                                    shadows: [
                                      BoxShadow(
                                          color:
                                              Colors.white12.withValues(alpha: 0.7),
                                          blurRadius: 10.0,
                                          spreadRadius: 0.1)
                                    ],
                                    color: Colors.red,
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18.0,
                                  ),
                                ),
                              )
                            : Container(),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 30,
                          color: Colors.blue,
                        ),
                        SizedBox(
                          width: 8.0,
                        ),
                        Flexible(
                          child: Text(
                            fetchText(),
                            style: TextStyle(
                              shadows: [
                                BoxShadow(
                                    color: Colors.white12.withValues(alpha: 0.7),
                                    blurRadius: 10.0,
                                    spreadRadius: 2.0)
                              ],
                              color: Colors.black,
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w500,
                              fontSize: 15.0,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          InkWell(
              onTap: () async {
                if (siteStatus == "pending") {
                  result = await Get.to(BrokerSurveyDetails(),
                      arguments: ["Analyser", null, id]);
                  if (result) {
                    fetchDetails();
                  }
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.2,
                buildCard(context, "Site Survey", siteStatus, Colors.blue),
              )),
          InkWell(
              onTap: () async {
                if (form1Status == "pending") {
                  result = await Get.to(BrokerFormDetails(), arguments: [
                    "Analyser",
                    null,
                    lists[0],
                    id,
                    list[0].ldId
                  ]);
                  if (result) {
                    fetchDetails();
                  }
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.3,
                buildCard(context, "FORM 1", form1Status, Colors.orange),
              )),
          InkWell(
              onTap: () async {
                if (form2Status == "pending") {
                  result = await Get.to(Form2SWOTScreen(),
                      arguments: [id??"", list[0].ldId??""]);
                  if (result) {
                    fetchDetails();
                  }
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.4,
                buildCard(context, "FORM 2 (SWOT)", form2Status, Colors.amber),
              )),
          InkWell(
              onTap: () async {
                if (lifeCycleStatus == "pending") {
                  result = await Get.to(BrokerPdfDetails(), arguments: [
                    "Analyser",
                    null,
                    null,
                    null,
                    null,
                    id??"",
                    list[0].ldId??""
                  ]);
                  if (result) {
                    fetchDetails();
                  }
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.5,
                buildCard(context, "Life-Cycle First Cut", lifeCycleStatus,
                    Colors.red),
              )),
          InkWell(
              onTap: () async {
                if (videoStatus == "pending") {
                  //   system.out.print("user_id " + lists[0]);
                  // print("id " + id);
                  // print("lId " + lists[0]);
                  result = await Get.to(AnalyserVideoScreen(),
                      arguments: [id, lists[0], "Analyser"]);
                  if (result) {
                    fetchDetails();
                  }
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.6,
                buildCard(
                    context, "Upload Video", videoStatus, Colors.purpleAccent),
              )),
        ],
      ),
    );
  }

  String fetchText() {
    return "${list[0].lAddr1??''}, ${list[0].lAddr2 ??""}, ${list[0].lLandmark ??''}, ${list[0].lSubcity ?? ""}, ${list[0].lCity ?? ""}, ${list[0].lPincode ??""}";
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Analyser Dashboard",
        style: TextStyle(
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w500,
          fontSize: 18.0,
        ),
      ),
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
                                'Changing Name',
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

  buildCard(BuildContext context, String title, String title2, Color color) {
    return Padding(
      padding: EdgeInsets.only(left: 10.0, right: 10.0, top: 8.0, bottom: 5.0),
      child: Container(
        height: 110.0,
        width: 400.0,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.all(Radius.circular(15.0)),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
          ),
          child: Container(
            padding: EdgeInsets.all(25),
            decoration: boxDecoration1(15, color),
            child: Column(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w800,
                    fontSize: 28.0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      title2,
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.white,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 10.0,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  buildServerDialog(BuildContext context) {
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
                                'Sending Data to Server',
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

  changeNameOk(BuildContext context) async {
    buildDialog(context);
    if (locationNameChangeController.text == "") {
      var snackBar = SnackBar(
        content: Text("Location name not given"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      var response = await FormServices.updateLocationName(
          id, locationNameChangeController.text);
      Get.back();
      if (response.statusCode == 200) {
        visual = false;
        var snackBar = SnackBar(
          content: Text("Location name updated"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        locationName = locationNameChangeController.text;

        Get.back();
      }
    }
  }

  _displayChangeNameDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Change Location Name'),
            content: SizedBox(
              height: 50,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: locationNameChangeController,
                      keyboardType: TextInputType.text,
                    ),
                  ]),
            ),
            actions: <Widget>[
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                  child: Text('Cancel')),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    changeNameOk(context);
                  },
                  child: Text('OK'))
            ],
          );
        });
  }

  void checkAnalyserDashboard(var jsonMap) async {
    if (siteStatus == "submitted" &&
        form1Status == "submitted" &&
        form2Status == "submitted" &&
        lifeCycleStatus == "submitted"
        // Video Not Mandatory
        // && videoStatus == "submitted"
    ) {
      sendDataToServer();
    }
  }

  void sendDataToServer() async {
    buildServerDialog(context);
    var response =
        await FormServices.updateLocationStage(lists[0], id, getCurrentTime());
    Get.back();
    if (response.statusCode == 200) {
      var snackBar = SnackBar(
        content: Text("Data Sent To Server"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    // IF VIDEO SUBMISSION IS STILL PENDING DON'T SEND USER TO HOME PAGE
    // IF VIDEO SUBMISSION IS DONE THEN SEND USER TO HOME PAGE
    if(videoStatus == "submitted"){
      Get.offAll(AnalyserHome());
    }

  }

  String getCurrentTime() {
    String time = "";
    time += DateTime.now().year.toString();
    time += "-";
    time += DateTime.now().month.toString();
    time += "-";
    time += DateTime.now().day.toString();
    time += " ";
    if (DateTime.now().hour > 10) {
      time += "0";
    }
    time += DateTime.now().hour.toString();
    time += ":";
    if (DateTime.now().minute > 10) {
      time += "0";
    }
    time += DateTime.now().minute.toString();
    time += ":";
    if (DateTime.now().second > 10) {
      time += "0";
    }
    time += DateTime.now().second.toString();
    return time;
  }
}
