import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/HiveDao/location_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_status_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/question_model.dart';
import 'package:wellness1/model/verifier_to_admin_response.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/Verifier/verifierDashBoard/heatMap.dart';
import 'package:wellness1/screens/Verifier/verifierDashBoard/verifierSurveyActivity.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/broker/brokerPdfDetails/brokerPdfDetails.dart';
import 'package:wellness1/services/form1services.dart';

class VerifierDashboard extends StatefulWidget {
  const VerifierDashboard({Key? key}) : super(key: key);

  @override
  _VerifierDashboardState createState() => _VerifierDashboardState();
}

class _VerifierDashboardState extends State<VerifierDashboard> {
  String id = Get.arguments[0]??"";
  LocationDetailsHiveDao? locationDetailsDao;
  LocationStatusHiveDao? locationStatusDao;
  List<LocationDetailsHiveModel> list = [];
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<String> lists = [];
  bool _inProcess=false;
  var jsonMap;
  String siteStatus = "status";
  String form1Status = "status";
  String form2Status = "status";
  String lifeCycleStatus = "status";
  TextEditingController locationNameChangeController = TextEditingController();
  var jsonString, jsonMapr;
  var responseResult = QuestionModel();
  List<Datum> questionModelList = [];
  String? locationName;
  double propertyFallRating = 0.0, analyserFallRating = 0.0;
  bool result = false;
  int? selectedSender;

  @override
  void initState() {
    print(id);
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
    list = allLocation??[];
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;
    locationStatusModelList = locationStatus??[];
    fetchApiCall();
  }

  void fetchApiCall() async {
    var response = await FormServices.getVerifierDashboard(id, lists[0]);
    var jsonString = response.body;
    jsonMap = jsonDecode(jsonString);

    print(jsonMap);
    if (jsonMap['survery_filled'] == "no") {
      siteStatus = "pending";
    } else {
      siteStatus = "submitted";
    }
    if (jsonMap['is_life_cycle_final_cut_filled'] == "no") {
      form1Status = "pending";
    } else {
      form1Status = "submitted";
    }

    if (jsonMap['is_heat_map_file_filled'] == "no") {
      form2Status = "pending";
    } else {
      form2Status = "submitted";
    }

    if (jsonMap['is_update_location_detail_rating_filled'] == "no") {
      lifeCycleStatus = "pending";
    } else {
      lifeCycleStatus = "submitted";
    }
    locationName = locationStatusModelList[0].lName;
    _inProcess = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: Container(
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
      padding: const EdgeInsets.only(left: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10.0,
          ),
          FadeAnimation(
            0.1, Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration:
              BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/screenCard.png'),fit: BoxFit.cover),
                  color: Colors.cyanAccent,
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Text(
                "Location: $locationName",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.9),
                        blurRadius: 10.0,
                        spreadRadius: 0.1)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w500,
                  fontSize: 18.0,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 10.0,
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
                            color: Colors.white12.withOpacity(0.7),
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
          SizedBox(
            height: 20,
          ),InkWell(
              onTap: () async {
                if (siteStatus == "pending") {
                  result =
                  await Get.to(VerifierSurveyActivity(), arguments: [id]);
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
                buildCard(context,
                    "Survey",siteStatus
                    ,Colors.blue ),
              )
          ),
          SizedBox(
            height: 2,
          ),
          InkWell(
              onTap: () async {
                if (form1Status == "pending") {
                  result = await Get.to(BrokerPdfDetails(), arguments: [
                    "Final",
                    null,
                    null,
                    null,
                    null,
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
                buildCard(context,
                    "Life Cycle Finalization",form1Status,Colors.yellow.shade700
                ),
              )),
          SizedBox(
            height: 2,
          ),
          InkWell(
              onTap: () async {
                if (form2Status == "pending") {
                  result =
                  await Get.to(HeatMapScreen(), arguments: [list[0].ldId]);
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
                buildCard(context,
                    "Heat Map",form2Status,Colors.pink
                ),
              )),
          /*TextButton(
            onPressed: () async {
              if (form2Status == "pending") {
                result =
                    await Get.to(HeatMapScreen(), arguments: [list[0].ldId]);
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
            child: Container(
              width: MediaQuery.of(context).size.width * 1,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Center(
                      child: Text(
                        "Heat Map",
                        style: TextStyle(fontSize: 25, color: Colors.white),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "$form2Status",
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),*/
          SizedBox(
            height: 2,
          ),
          InkWell(
              onTap: () async {
                if (lifeCycleStatus == "pending") {
                  _displayRatingDialog(context);
                } else {
                  var snackBar = SnackBar(
                      content: Text("Already Submitted"),
                      duration: Duration(seconds: 2));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: FadeAnimation(
                0.5,
                buildCard(context,
                    "Rate Property/Analyser",lifeCycleStatus,Colors.orange.shade700
                ),
              )
          ),
          SizedBox(
            height: 10,
          ),
          siteStatus == "submitted" && lifeCycleStatus == "submitted"
              ? FadeAnimation(
                0.3, Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                    child: GestureDetector(
                      child: Container(
                        margin: EdgeInsets.only(top: 10),
                        height: 50,
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                            color: Color(0xFFABABAB).withOpacity(0.7),
                            blurRadius: 4.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                            color:
                                selectedSender == 1 ? Colors.green : Colors.white,
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Center(child: Text('Send Data to Approver')),
                      ),
                      onTap: () {
                        sendDataToAdmin("13", getCurrentTime(), lists[0], id);
                        if (selectedSender == 0) {
                          selectedSender = 1;
                        } else {
                          selectedSender = 0;
                        }
                        setState(() {});
                      },
                    ),
                  ),
              )
              : Container(),
          SizedBox(
            height: 10,
          ),
          siteStatus == "submitted" &&
                  lifeCycleStatus == "submitted" &&
                  locationStatusModelList[0].lStage != "10"
              ? FadeAnimation(
                0.4, Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                    child: GestureDetector(
                      child: Container(
                        height: 50,
                        margin: EdgeInsets.only(bottom: 20,top: 10),
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFABABAB).withOpacity(0.7),
                                blurRadius: 4.0,
                                spreadRadius: 3.0,
                              ),
                            ],
                            color:
                                selectedSender == 2 ? Colors.green : Colors.white,
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Center(child: Text('Send Data to Admin')),
                      ),
                      onTap: () {
                        sendDataToAdmin("10", getCurrentTime(), lists[0], id);
                        if (selectedSender == 0) {
                          selectedSender = 2;
                        } else {
                          selectedSender = 0;
                        }
                        setState(() {});
                      },
                    ),
                  ),
              )
              : Container(),
          SizedBox(
            height: 5,
          )
        ],
      ),
    );
  }

  buildCard(BuildContext context,String title,String title2,Color color) {
    return Padding(
      padding:
      EdgeInsets.only(left: 10.0, right: 10.0, top: 8.0, bottom: 5.0),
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
                color: Color(0xFFABABAB).withOpacity(0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
          ),
          child: Container(
            padding: EdgeInsets.all(30),
            decoration: boxDecoration1(15,color),
            child: Column(
              children: [
                Text(
                  title,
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
                    fontSize: 24.0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child:Text(title2,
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


  String fetchText() {
    return (list[0].lAddr1??"") +
        ", " +
       ( list[0].lAddr2??"") +
        ", " +
        (list[0].lLandmark??"") +
        ", " +
        (list[0].lSubcity??"") +
        ", " +
       ( list[0].lCity??"") +
        ", " +
        (list[0].lPincode??"");
  }

  _displayRatingDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Rating'),
            content: Container(
              width: 300,
              child: ListView(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Property rating (1 To 5)',
                          style:
                              TextStyle(color: Colors.black, fontSize: 18.0)),
                      SizedBox(
                        height: 20.0,
                      ),
                      RatingBar.builder(
                        initialRating: 0.0,
                        itemPadding: EdgeInsets.only(left: 5.0),
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          switch (index) {
                            case 0:
                              return Icon(
                                Icons.star,
                                color: Colors.red,
                              );
                            case 1:
                              return Icon(
                                Icons.star,
                                color: Colors.redAccent,
                              );
                            case 2:
                              return Icon(
                                Icons.star,
                                color: Colors.amber,
                              );
                            case 3:
                              return Icon(
                                Icons.star,
                                color: Colors.lightGreen,
                              );
                            case 4:
                              return Icon(
                                Icons.star,
                                color: Colors.green,
                              );
                            default:
                              return Icon(
                                Icons.star,
                                color: Colors.green,
                              );
                          }
                        },
                        onRatingUpdate: (rating) {
                          setState(() {
                            propertyFallRating = rating;
                          });
                        },
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Analyser rating (1 To 5)',
                          style:
                              TextStyle(color: Colors.black, fontSize: 18.0)),
                      SizedBox(
                        height: 20.0,
                      ),
                      RatingBar.builder(
                        initialRating: 0.0,
                        itemPadding: EdgeInsets.only(left: 5.0),
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          switch (index) {
                            case 0:
                              return Icon(
                                Icons.star,
                                color: Colors.red,
                              );
                            case 1:
                              return Icon(
                                Icons.star,
                                color: Colors.redAccent,
                              );
                            case 2:
                              return Icon(
                                Icons.star,
                                color: Colors.amber,
                              );
                            case 3:
                              return Icon(
                                Icons.star,
                                color: Colors.lightGreen,
                              );
                            case 4:
                              return Icon(
                                Icons.star,
                                color: Colors.green,
                              );
                            default:
                              return Icon(
                                Icons.star,
                                color: Colors.green,
                              );
                          }
                        },
                        onRatingUpdate: (rating) {
                          setState(() {
                            analyserFallRating = rating;
                          });
                        },
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton(
                  child: new Text('Cancel'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Get.back();
                  }),
              ElevatedButton(
                  child: new Text('Submit'),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                      ),
                  onPressed: () {
                    if (propertyFallRating.toInt() == 0 ||
                        analyserFallRating.toInt() == 0) {
                      var snackBar = SnackBar(
                        content: Text("Please fill both ratings"),
                        duration: Duration(seconds: 2),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    } else {
                      sendRatingToServer(
                          propertyFallRating, analyserFallRating);
                    }
                  })
            ],
          );
        });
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
                                'Sending Data to Server',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'Please Wait...',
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

  void sendRatingToServer(
      double propertyFallRating, double analyserFallRating) async {
    buildDialog(context);
    String locationRating = propertyFallRating.toInt().toString();
    String analyserRating = analyserFallRating.toInt().toString();
    var response = await FormServices.addRateProperty(
        locationRating, analyserRating, list[0].ldId??"");
    Get.back();
    if (response.statusCode == 200) {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Rating Updated"),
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
    Get.back();
    fetchDetails();
  }

  void sendDataToAdmin(String stage, String time, String id, String lId) async {
    buildDialog(context);
    VerifierToAdminResponse response = VerifierToAdminResponse(lId:lId,lStage:stage,lsStageBy:id,lsStageTime:  time  );
    // response.setL_id = lId;
    // response.setL_stage = stage;
    // response.setLs_stage_by = id;
    // response.setLs_stage_time = time;
    var request = await FormServices.updateLocationStatusForVerifier(response);
    if (request.statusCode == 200) {
      var snackBar = SnackBar(
          content: Text("Data Successfully Sent"),
          duration: Duration(seconds: 2));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      var snackBar = SnackBar(
          content: Text("Something went wrong"),
          duration: Duration(seconds: 2));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    Get.offAll(VerifierHome());
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor:Color(0xff4CAF50),
      title: Text(
        "Verifier Dashboard",
        style: TextStyle(
         /* shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w500,
          fontSize: 18.0,
        ),
      ),
    );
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
