import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/form2_model.dart';
import 'package:wellness1/model/form2_server_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/services/form1services.dart';

class Form2SWOTScreen extends StatefulWidget {
  const Form2SWOTScreen({super.key});

  @override
  _Form2SwotAnalysis createState() => _Form2SwotAnalysis();
}

class _Form2SwotAnalysis extends State<Form2SWOTScreen> {
  String locationId = Get.arguments[0]??"";
  String locationDetailId = Get.arguments[1]??"";
  TextEditingController textController = TextEditingController();
  List<String> strengthList = [];
  List<String> weaknessList = [];
  List<String> opportunityList = [];
  List<String> threatList = [];
  List<String> recommendationList = [];
  String currentStrength = "Click here to add strength";
  String currentOpportunity = "Click here to add opportunity";
  String currentWeakness = "Click here to add weakness";
  String currentThreat = "Click here to add threat";
  String currentRecommendation = "Click here to add recommendation";
  List<String> prefList = [];

  @override
  void initState() {
    fetchUser();
    super.initState();
  }

  fetchUser() async {
    prefList = await UserPreferences.getDataList();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        appBar: buildAppBar(context),
        body: buildScreen(),
      ),
    );
  }

  Widget buildScreen() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 1,
      width: MediaQuery.of(context).size.width * 1,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 13.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      _displayAddTextDialog(context, "Strength");
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Color(0xff237bd4),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFABABAB).withValues(alpha: 0.7),
                            blurRadius: 4.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              "S",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 55.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              "Strength",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              strengthList.isNotEmpty
                                  ? "${strengthList.length}"
                                  : currentStrength,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 10.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _displayAddTextDialog(context, "Weakness");
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Color(0xffe76433),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFABABAB).withValues(alpha: 0.7),
                            blurRadius: 4.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              "W",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 55.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              "Weakness",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              weaknessList.isNotEmpty
                                  ? "${weaknessList.length}"
                                  : currentWeakness,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 10.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      _displayAddTextDialog(context, "Opportunity");
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Color(0xff74ee66),
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFABABAB).withValues(alpha: 0.7),
                            blurRadius: 4.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              "O",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 55.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              "Opportunity",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              opportunityList.isNotEmpty
                                  ? "${opportunityList.length}"
                                  : currentOpportunity,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 10.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _displayAddTextDialog(context, "Threat");
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Color(0xffde4e5b),
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFABABAB).withValues(alpha: 0.7),
                            blurRadius: 4.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              "T",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 55.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              "Threat",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              threatList.isNotEmpty
                                  ? "${threatList.length}"
                                  : currentThreat,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 10.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  _displayAddTextDialog(context, "Recommendation");
                },
                child: Container(
                  height: 150,
                  // width: 160,
                  decoration: BoxDecoration(
                    color: Color(0xe84edae7),
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFFABABAB).withValues(alpha: 0.7),
                        blurRadius: 4.0,
                        spreadRadius: 3.0,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Text(
                          "R",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 55.0,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Text(
                          "Recommendation",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.0,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Text(
                          recommendationList.isNotEmpty
                              ? "${recommendationList.length}"
                              : currentRecommendation,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 10.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _displayAddTextDialog(BuildContext context, String title) async {
    List<String> displayList = [];
    if (title == "Strength") {
      displayList = strengthList;
    } else if (title == "Weakness") {
      displayList = weaknessList;
    } else if (title == "Opportunity") {
      displayList = opportunityList;
    } else if (title == "Threat") {
      displayList = threatList;
    } else {
      displayList = recommendationList;
    }
    return showDialog(
        context: context,
        builder: (context) {
          return Center(
            child: SingleChildScrollView(
              child: WillPopScope(
                onWillPop: () => Future.value(false),
                child: Dialog(
                  // title: Text(title),
                  child: StatefulBuilder(
                      builder: (BuildContext context, StateSetter setState) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(25.0),
                        child: Container(
                          // height: 200,
                          margin: MediaQuery.of(context).viewInsets,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(15)),
                          width: 300,
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(title),
                                ListView.builder(
                                    shrinkWrap: true,
                                    physics: ClampingScrollPhysics(),
                                    itemCount: displayList.length,
                                    itemBuilder: (context, index) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                    "${index + 1}. ${displayList[index]}"),
                                              ),
                                              IconButton(
                                                  onPressed: () {
                                                    displayList.removeAt(index);
                                                    setState(() {});
                                                  },
                                                  icon: Icon(
                                                    Icons.delete,
                                                    color: Colors.red,
                                                  ))
                                            ],
                                          ),
                                          SizedBox(
                                            height: 8,
                                          )
                                        ],
                                      );
                                    }),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  //   crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                          autovalidateMode: AutovalidateMode.always,
                                          controller: textController,
                                          keyboardType: TextInputType.text,
                                          decoration: InputDecoration(
                                              labelText: 'Add here',
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10)))),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    IconButton(
                                      color: Colors.green,
                                      onPressed: () {
                                        if (textController.text.trim().isEmpty) {
                                          var snackBar = SnackBar(
                                            content: Text("Please fill"),
                                            duration: Duration(seconds: 2),
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(snackBar);
                                        } else if (displayList.length == 10) {
                                          redSnack("Only 10 $title allowed");
                                          setState(() {});
                                        } else {
                                          displayList.add(textController.text.trim().toString());
                                          textController.text = "";
                                          setState(() {});
                                        }
                                      },
                                      icon: Icon(
                                        Icons.send,
                                        size: 35,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10))),
                                      child: Text('Done'),
                                      onPressed: () {
                                        if (title == "Strength") {
                                          strengthList = displayList;
                                          textController.text = "";
                                        } else if (title == "Weakness") {
                                          weaknessList = displayList;
                                          textController.text = "";
                                        } else if (title == "Opportunity") {
                                          opportunityList = displayList;
                                          textController.text = "";
                                        } else if (title == "Threat") {
                                          threatList = displayList;
                                          textController.text = "";
                                        } else {
                                          recommendationList = displayList;
                                          textController.text = "";
                                        }
                                        setState(() {});
                                        Get.back();
                                      }),
                                )
                              ]),
                        ),
                      ),
                    );
                  }),
                  // actions: <Widget>[
                  //   ElevatedButton(
                  //       style: ElevatedButton.styleFrom(
                  //           backgroundColor: Colors.green,
                  //           shape: RoundedRectangleBorder(
                  //               borderRadius: BorderRadius.circular(10))),
                  //       child: Text('Done'),
                  //       onPressed: () {
                  //         if (title == "Strength") {
                  //           strengthList = displayList;
                  //           textController.text = "";
                  //         } else if (title == "Weakness") {
                  //           weaknessList = displayList;
                  //           textController.text = "";
                  //         } else if (title == "Opportunity") {
                  //           opportunityList = displayList;
                  //           textController.text = "";
                  //         } else if (title == "Threat") {
                  //           threatList = displayList;
                  //           textController.text = "";
                  //         } else {
                  //           recommendationList = displayList;
                  //           textController.text = "";
                  //         }
                  //         setState(() {});
                  //         Get.back();
                  //       }),
                  // ],
                ),
              ),
            ),
          );
        });
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Form 2(SWOT ANALYSIS)",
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
          fontSize: 18.0,
        ),
      ),
      actions: [
        IconButton(
            onPressed: () {
              if (strengthList.isEmpty) {
                var snackBar = SnackBar(
                  content: Text("Please add at least one data for strength"),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (weaknessList.isEmpty) {
                var snackBar = SnackBar(
                  content: Text("Please add at least one data for weakness"),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (opportunityList.isEmpty) {
                var snackBar = SnackBar(
                  content: Text("Please add at least one data for opportunity"),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (threatList.isEmpty) {
                var snackBar = SnackBar(
                  content: Text("Please add at least one data for threat"),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (recommendationList.isEmpty) {
                var snackBar = SnackBar(
                  content:
                      Text("Please add at least one data for recommendation"),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                Form2Model form2 = Form2Model();
                form2.setLocationId = locationId;
                form2.setLocation_detail_id = locationDetailId;
                form2.setUser_id = prefList[0];
                form2.setCreated_at = getCurrentTime();
                form2.setS_analysis_json = jsonEncode(strengthList??[]);
                form2.setW_analysis_json = jsonEncode(weaknessList??[]);
                form2.setO_analysis_json = jsonEncode(opportunityList??[]);
                form2.setT_analysis_json = jsonEncode(threatList??[]);
                form2.setR_analysis_json = jsonEncode(recommendationList??[]);
                log("Form2Model full JSON1: ${jsonEncode(form2.toJson())}");
                uploadForm2ToServer(form2);
              }
            },
            icon: Icon(Icons.send))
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
              decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(15)),
              height: 100,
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

  void uploadForm2ToServer(Form2Model form2Model) async {
    log("Form2Model JSON: ${jsonEncode(form2Model.toJson())}");
    buildDialog(context);
    Form2ServerModel form2serverModel = Form2ServerModel();
    form2serverModel.setServerFormResponse = form2Model;
    log("Form2ServerModel JSON: ${jsonEncode(form2serverModel.toJson())}");
    var response = await FormServices.addSWOTAnalysis(form2serverModel);
    Get.back();
    if (response.statusCode == 200) {
      log('ibf${response.body}');
      var snackBar = SnackBar(
        content: Text("Successfully Submitted"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      var snackBar = SnackBar(
        content: Text("Something Went Wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: false);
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

  Future<bool> _onBackPressed() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Back'),
        content: Text("All data will be lost"),
        actions: <Widget>[
          ElevatedButton(
            child: Text('Go to Dashboard'),
            onPressed: () {
              // Close the dialog and return true when the user presses 'Go to Dashboard'
              Get.back(result: true);
            },
          ),
          ElevatedButton(
            child: Text('Cancel'),
            onPressed: () {
              // Close the dialog and return false when the user presses 'Cancel'
              Get.back(result: false);
            },
          ),
        ],
      ),
    ).then((value) => value ?? false); // Handle null case by returning 'false'
  }

}
