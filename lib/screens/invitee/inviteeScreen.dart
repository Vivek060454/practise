import 'dart:convert';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/services/form1services.dart';
import '../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../Hive/HiveDao/schedule_meeting_hive_dao.dart';
import '../../Hive/HiveDao/user_details_hive_dao.dart';
import '../../Hive/hiveModel/location_status_hive_model.dart';
import '../../Hive/hiveModel/schedule_meeting_hive_model.dart';
import '../../Hive/hiveModel/user_details_hive_model.dart';

class InviteeScreen extends StatefulWidget {
  const InviteeScreen({Key? key}) : super(key: key);

  @override
  _InviteeScreenState createState() => _InviteeScreenState();
}

class _InviteeScreenState extends State<InviteeScreen> {
  UserDetailsHiveDao? userDetailsHiveDao;
  String type = Get.arguments[3]??"";
  List<UserDetailsHiveModel> userDetailsModel = [];
  List<int>? selectedTileList;
  List<String> selectedInviteeList = [];
  String id = Get.arguments[1]??"";
  String userId = Get.arguments[2]??"";
  DateTime date = Get.arguments[0]??DateTime.now();
  LocationStatusHiveDao? locationStatusHiveDao;
  ScheduleMeetingHiveDao? scheduleMeetingHiveDao;

  @override
  void initState() {
    userDetailsHiveDao = UserDetailsHiveDao();
    locationStatusHiveDao = LocationStatusHiveDao();
    scheduleMeetingHiveDao = ScheduleMeetingHiveDao();
    fetchDetails();
    super.initState();
  }

  fetchDetails() async {
    final details = userDetailsHiveDao?.getAllSelectedUserDetails();
    userDetailsModel = details??[];
    selectedTileList = List.filled(userDetailsModel.length, 0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: buildAppBar(),
            body: Container(
              margin: EdgeInsets.only(bottom: 10),
              width: MediaQuery.of(context).size.width * 1,
              height: MediaQuery.of(context).size.height * 1,
              // decoration: boxDecoration(0.0),
              child: userDetailsModel.length != 0
                  ? buildScreen()
                  : Center(
                      child: Text("No Details Available"),
                    ),
            )));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Select Invitees",
        style: TextStyle(
         /* shadows: [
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
        IconButton(
            onPressed: () {
              if (type == "4") {
                locationStageChange(
                    "${date.year}-${date.month}-${date.day}",
                    "${date.hour}-${date.month}",
                    "1",
                    jsonEncode(selectedInviteeList),
                    "");
              } else {
                locationStageChangeForVerifier(
                    "${date.year}-${date.month}-${date.day}",
                    "${date.hour}-${date.month}",
                    jsonEncode(selectedInviteeList),
                    "1",
                    "");
              }
            },
            icon: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 25.0,
              ),
            ))
      ],
    );
  }

  buildDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
              height: 100,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.0)),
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

  void locationStageChangeForVerifier(String selectedDate, String selectedTime,
      String invitees, String action, String remark) async {
    // buildDialog(context);
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Invite'
    );
    var response = await FormServices.bookMeetingVerifier(
        id, userId, selectedDate, selectedTime, invitees, action, remark);
    var jsonMap;
    if (response.statusCode == 200) {
      Get.back();
      Get.offAll(VerifierHome());
      jsonMap = jsonDecode(response.body);
      var responseMessage = jsonMap['msg'];
      var responseData = jsonMap['data'];
      var responseLocation = responseData['locations'];
      var responseSchedule = responseData['schedule_meeting'];

      if (responseMessage == "SUCCESS") {
        var snackBar = SnackBar(
          content: Text("Location booked"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        final locationStatusBox = Boxes.getLocationStatus();
        final scheduleMeetingBox = Boxes.getScheduleMeeting();

        final location = LocationStatusHiveModel.fromJson(responseLocation);
        locationStatusBox.add(location);

        for (int i = 0; i < responseSchedule.length; i++) {
          final schedule = ScheduleMeetingHiveModel.fromJson(responseSchedule[i]);
          scheduleMeetingBox.add(schedule);
        }
      }
      else {
        var snackBar = SnackBar(
          content: Text("Location is already booked by someone"),
          duration: Duration(seconds: 2),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
      Get.offAll(VerifierHome());
    }
    else {
      var snackBar = SnackBar(
        content: Text("Something went wrong in side failure"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // Get.back();
      Get.offAll(VerifierHome());
    }
    Get.back();
    Get.offAll(VerifierHome());
  }

  void locationStageChange(String selectedDate, String selectedTime,
      String reschedule, String invitees, String remark) async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Invite'
    );
    var response = await FormServices.bookMeetingAnalyser(
        id, userId, selectedDate, selectedTime, reschedule, invitees, remark);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      var jsonMap = json.decode(jsonString);
      var responseMessage = jsonMap['msg'];
      var responseData = jsonMap['data'];
      var responseLocation = responseData[0]['locations'];
      var responseSchedule = responseData[0]['schedule_meeting'];
      if (responseMessage == "Already Booked") {
        var snackBar = SnackBar(
          content: Text("Location is already booked by someone"),
          duration: Duration(seconds: 2),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
      else {
        var snackBar = SnackBar(
          content: Text("Location booked"),
          duration: Duration(seconds: 2),
        );

        final locationStatusBox = Boxes.getLocationStatus();
        final scheduleMeetingBox = Boxes.getScheduleMeeting();
        final location = LocationStatusHiveModel.fromJson(responseLocation);
        locationStatusBox.add(location);

        for (int i = 0; i < responseSchedule.length; i++) {
          final schedule = ScheduleMeetingHiveModel.fromJson(responseSchedule[i]);
          scheduleMeetingBox.add(schedule);
        }

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
      Get.back();
      Get.offAll(AnalyserHome());
    }
  }

  Widget buildScreen() {
    return ListView.builder(
        itemCount: userDetailsModel.length,
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(top:10,left: 10,right: 10),
                height: 60.0,
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.6),
                          blurRadius: 10.0,
                          spreadRadius: 4.0)
                    ],
                    color: selectedTileList?[index] == 1
                        ? Colors.cyanAccent
                        : Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15.0))),
                child: ListTile(
                  onTap: () {
                    if (selectedTileList?[index] == 0) {
                      selectedTileList?[index] = 1;
                      selectedInviteeList.add(userDetailsModel[index].uId??"");
                    } else {
                      selectedTileList?[index] = 0;
                      selectedInviteeList.remove(userDetailsModel[index].uId);
                    }
                    setState(() {});
                  },
                  selected: selectedTileList?[index] == 1 ? true : false,
                  title: Text(
                    userDetailsModel[index].uName??"",
                    style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.white.withOpacity(0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: Colors.black,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w500,
                      fontSize: 17.0,
                    ),
                  ),
                  subtitle: Text(
                    userDetailsModel[index].uType == "4"
                        ? 'Analyser'
                        : userDetailsModel[index].uType == "5"
                            ? 'Verifier'
                            : 'Not Defined',
                    style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.white.withOpacity(0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: userDetailsModel[index].uType == "4"
                          ? Colors.red
                          : userDetailsModel[index].uType == "5"
                          ? Colors.green.shade900
                          : Colors.white,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.0,
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_circle_outline,
                    color: selectedTileList?[index] == 1
                        ? Colors.red
                        : Colors.white70,
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              )
            ],
          );
        });
  }
}
