import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/survey_model.dart';
import 'package:wellness1/screens/broker/brokerDataDetails/imageView.dart';
import 'package:wellness1/screens/drawerScreen/reusable_pdf_widget.dart';
import 'package:wellness1/services/form1services.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;
import '../../../Hive/HiveDao/location_details_hive_dao.dart';
import '../../../Hive/HiveDao/location_form1_hive_dao.dart';
import '../../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../../Hive/HiveDao/user_details_hive_dao.dart';
import '../../../Hive/hiveModel/location_details_hive_model.dart';
import '../../../Hive/hiveModel/location_status_hive_model.dart';

class BrokerData extends StatefulWidget {
  const BrokerData({Key? key}) : super(key: key);

  @override
  _BrokerDataState createState() => _BrokerDataState();
}

class _BrokerDataState extends State<BrokerData> {
  String id = Get.arguments[0]??"";
  String comeFromMain = Get.arguments[1]??"";
  LocationDetailsHiveDao? locationDetailsHiveDao;
  LocationStatusHiveDao? locationStatusHiveDao;
  UserDetailsHiveDao? userDetailsHiveDao;
  LocationForm1HiveDao? form1HiveDao;
  List<LocationDetailsHiveModel> locationDetailsModelList = [];
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<UserDetailsHiveModel> userDetailsModelList = [];
  List<UserDetailsHiveModel> userCallingModelList = [];
  List<LocationForm1HiveModel> locationForm1ResponseModelList = [];
  List<String> callingDetailsList = [];
  var responseResult = SurveyModel();
  var jsonString, jsonMap;
  bool isLoading=false;
  int? length;
  bool _allowWriteFile = false;
  String progress = "";
  Dio dio = Dio();

  @override
  void initState() {
    isLoading = true;
    locationDetailsHiveDao = LocationDetailsHiveDao();
    locationStatusHiveDao = LocationStatusHiveDao();
    userDetailsHiveDao = UserDetailsHiveDao();
    form1HiveDao = LocationForm1HiveDao();
    fetchDetails();
    super.initState();
  }

  void fetchDetails() async {
    var details = locationDetailsHiveDao?.getSelectedLocationDetail(id);
    var status = locationStatusHiveDao?.getSelectedLocationStatus(id);

    locationDetailsModelList = details??[];
    locationStatusModelList = status??[];
    var form1Response = form1HiveDao?.getSelectedForm1Response(id, locationStatusModelList[0].lCreatedBy??"");
    locationForm1ResponseModelList = form1Response ??[];
    var userDetails = userDetailsHiveDao?.getUserDetailsById(locationStatusModelList[0].lCreatedBy??"");
    userDetailsModelList = userDetails??[];
    var response = await FormServices.getSurveyAnswers("3", id);
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
      length = jsonMap.length;
    }
    isLoading = false;
    print(form1Response);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(backgroundColor: Colors.white, appBar: buildAppBar(), body: body()));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "WF Lead App",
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
          fontSize: 19.0,
        ),
      ),
      actions: [
        IconButton(
            onPressed: () {
              _displayCallDialog(context);
            },
            icon: Icon(Icons.call))
      ],
    );
  }

  Widget body() {
    return Container(
      width: MediaQuery.of(context).size.width * 1,
      height: MediaQuery.of(context).size.height * 1,
      color: Colors.white30,
      //decoration: boxDecoration(0.0),
      child: isLoading
          ? Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
              ),
            )
          : SingleChildScrollView(child: buildScreen()),
    );
  }

  Widget buildScreen() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 5,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Broker/Realtor Survey Review Score : ${locationDetailsModelList[0].lPercentage} %",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 2,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Filled By: ${userDetailsModelList[0].uName}",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          buildListView(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text("Broker Form 1 Response",
                style: TextStyle(
                  shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 19.0,
                )),
          ),
          SizedBox(
            height: 5.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          buildSecondListView(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text("Image Related to Location", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
          ),
          SizedBox(
            height: 5.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          buildThirdListView(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text("Floor Plan", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
          ),
          SizedBox(
            height: 5.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          buildFourthView(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text("Broker Rating Review", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: 5.0,
          ),
          buildFinalView(),
          SizedBox(
            height: 10.0,
          )
        ],
      ),
    );
  }

  Widget buildListView() {
    return Container(
      margin: EdgeInsets.only(top: 7, right: 7, bottom: 7),
      padding: EdgeInsets.only(top: 6, bottom: 6, right: 5, left: 5),
      decoration: BoxDecoration(
          color: Colors.transparent,
          // boxShadow: [
          //   BoxShadow(
          //     color:Colors.transparent.withOpacity(0.7),
          //     blurRadius: 4.0,
          //     spreadRadius: 3.0,
          //   ),
          // ],
          borderRadius: BorderRadius.all(Radius.circular(15.0))),
      child: ListView.builder(
          itemCount: jsonMap.length,
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            return FadeAnimation(
              0.2,
              Container(
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                    color: Color(0xFFABABAB).withOpacity(0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ], color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(8.0))),
                margin: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Q.${index + 1} ${jsonMap[index]['question']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: Colors.black,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ),
                    ),
                    SizedBox(
                      height: 2,
                    ),
                    fetchDynamicAns(jsonMap, index),
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 10.0),
                    //   child: Divider(
                    //     thickness: 2.0,
                    //     color: Colors.black,
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget fetchDynamicAns(var jsonMap, int index) {
    var jString = jsonMap[index]['ls_answer_with_marks'];
    if (jString != null) {
      String ans = "";
      var map = jsonDecode(jString);
      var subOption = map['sub_options'];
      if (subOption == null) {
        var optionLabelMap = map['option_label_name'];
        ans += optionLabelMap;
        return Text("$ans",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.green,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ));
      } else {
        if (subOption.length > 0) {
          return ListView.builder(
              itemCount: subOption.length,
              physics: ClampingScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Text(
                    "${subOption[index]['sub_ans_label']}  "
                    "${subOption[index]['sub_ans']}",
                    style: TextStyle(
                      shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                      color: Colors.green,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 15.0,
                    ));
              });
        } else {
          ans += subOption['marks'];
          return Text("$ans",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.green,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ));
        }
      }
    } else {
      var jString = jsonMap[index]['ls_answer'];
      return Text("$jString",
          style: TextStyle(
            shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
            color: Colors.green,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ));
    }
  }

  Widget buildSecondListView() {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.only(top: 6, bottom: 6),
      decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.all(Radius.circular(15.0))),
      child: ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: locationForm1ResponseModelList.length,
          itemBuilder: (context, index) {
            var jsonStr = locationForm1ResponseModelList[index].responseJson;
            var jsonMapr = json.decode(jsonStr??"");
            return FadeAnimation(
              0.2,
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                    color: Color(0xFFABABAB).withOpacity(0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ], color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(8.0))),
                margin: EdgeInsets.all(5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Question: ${jsonMapr['question']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: Colors.black,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ),
                    ),
                    jsonMapr['remark'] != ""
                        ? SizedBox(
                            height: 2,
                          )
                        : Container(),
                    jsonMapr['remark'] != ""
                        ? Text(
                            "Remark: ${jsonMapr['remark']}",
                            style: TextStyle(
                              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                              color: Colors.white,
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w600,
                              fontSize: 15.0,
                            ),
                          )
                        : Container(),
                    SizedBox(
                      height: 4,
                    ),
                    Text("Response: ${jsonMapr['response']}",
                        style: TextStyle(
                          shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                          color: jsonMapr['response'].toString().toLowerCase() == "no" ? Colors.red : Colors.green,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ))
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 20.0),
                    //   child: Divider(
                    //     thickness: 2.0,
                    //     color: Colors.black,
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget buildThirdListView() {
    var jsonPhotoString = locationDetailsModelList[0].lPhoto;
    var jsonPhotoMap = json.decode(jsonPhotoString??"");
    print(jsonPhotoMap);
    return Container(
      height: 240,
      child: ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: jsonPhotoMap.length,
          itemBuilder: (context, index) {
            return Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                        height: 200,
                        width: 200,
                        child: GestureDetector(
                          child: Image.network(
                            baseUrl + imagePrefix + jsonPhotoMap[index]['imageName'],
                            fit: BoxFit.contain,
                          ),
                          onTap: () async {
                            bool result = await Get.to(ImageScreen(), arguments: [id, comeFromMain]);
                            if (result) {
                              fetchDetails();
                            }
                          },
                        )),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "${jsonPhotoMap[index]['imageType']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: Colors.black,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 20,
                )
              ],
            );
          }),
    );
  }

  Widget buildFourthView() {
    return Container(
      height: 70,
      width: MediaQuery.of(context).size.width * 1,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
          color: Colors.black45,
          boxShadow: [
            BoxShadow(
              color: Color(0xFFABABAB).withOpacity(0.7),
              blurRadius: 4.0,
              spreadRadius: 3.0,
            ),
          ],
          borderRadius: BorderRadius.all(Radius.circular(8.0))),
      //padding: const EdgeInsets.fromLTRB(10.0, 0, 10.0, 0),
      child: GestureDetector(
        onTap: () {
          if (locationDetailsModelList[0].lFloorPlan != "" && locationDetailsModelList[0].lFloorPlan != null) {
            checkExistence(locationDetailsModelList[0].lFloorPlan??"");
          } else {
            var snackBar = SnackBar(
              content: Text('Not Available'),
              duration: Duration(seconds: 2),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        child: Row(
          children: [
            Icon(Icons.picture_as_pdf, size: 40, color: Colors.redAccent),
            SizedBox(
              width: 10,
            ),
            Flexible(
                child: Text(
              locationDetailsModelList[0].lFloorPlan != "" && locationDetailsModelList[0].lFloorPlan != null ? "${locationDetailsModelList[0].lFloorPlan}" : "N / A",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.white,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w500,
                fontSize: 15.0,
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget buildFinalView() {
    return Container(
      padding: EdgeInsets.all(7),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
          color: Colors.black45,
          boxShadow: [
            BoxShadow(
              color: Color(0xFFABABAB).withOpacity(0.7),
              blurRadius: 4.0,
              spreadRadius: 3.0,
            ),
          ],
          borderRadius: BorderRadius.all(Radius.circular(8.0))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Rate this location(based on Business Potential): ${locationDetailsModelList[0].bRating1} star",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "Good Foot Fall in front of shop: ${locationDetailsModelList[0].bRating2} star",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "HIG: ${locationDetailsModelList[0].bRating3} star",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "MIG: ${locationDetailsModelList[0].bRating4} star",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "LIG: ${locationDetailsModelList[0].bRating5} star",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "Good number of doctors available: ${locationDetailsModelList[0].bRating6}",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.white,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  _displayCallDialog(BuildContext context) async {
    userCallingModelList.clear();
    if (locationStatusModelList[0].lCreatedBy != null && !(locationStatusModelList[0].lCreatedBy == '0')) {
      callingDetailsList.add(locationStatusModelList[0].lCreatedBy??"");
    }
    if (locationStatusModelList[0].lAnalyser != null && !(locationStatusModelList[0].lAnalyser == '0')) {
      callingDetailsList.add(locationStatusModelList[0].lAnalyser??"");
    }
    for (int i = 0; i < callingDetailsList.length; i++) {
      var call = userDetailsHiveDao?.getUserDetailsById(callingDetailsList[i]);
      userCallingModelList.add(call![0]);
    }
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            child: Container(
              width: 500,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Color(0xFFABABAB).withOpacity(0.7),
                  //     blurRadius: 4.0,
                  //     spreadRadius: 3.0,
                  //   ),
                  // ],
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              //height: 180,
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                userCallingModelList.length >= 1
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Make Call',
                            style: TextStyle(
                              shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                              color: Colors.black,
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w800,
                              fontSize: 20.0,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 5.0,
                            ),
                            child: Text('Name : ${userCallingModelList[0].uName}'),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5.0, right: 5.0),
                                child: Text('Number : ${userCallingModelList[0].uMobileNo}'),
                              ),
                              GestureDetector(
                                child: Text(
                                  'Call me',
                                  style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                onTap: () {
                                  UrlLauncher.launch('tel: ${userCallingModelList[0].uMobileNo}');
                                },
                              )
                            ],
                          ),
                          Text(
                            '(Broker)',
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      )
                    : Container(),
                Divider(height: 30, color: Colors.white70),
                userCallingModelList.length >= 2
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 5.0,
                            ),
                            child: Text('Name : ${userCallingModelList[1].uName}'),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 5.0,
                                ),
                                child: Text('Number : ${userCallingModelList[1].uMobileNo}'),
                              ),
                              GestureDetector(
                                child: Text(
                                  'Call me',
                                  style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                onTap: () {
                                  UrlLauncher.launch('tel: ${userCallingModelList[1].uMobileNo}');
                                },
                              )
                            ],
                          ),
                          Text(
                            '(Analyser)',
                            style: TextStyle(color: Colors.purpleAccent),
                          )
                        ],
                      )
                    : Container()
              ]),
            ),
            backgroundColor: Colors.transparent,
          );
        });
  }

  void checkExistence(String pdfString) async {
    String url = baseUrl + downloadUrl + pdfString;
    String extension = url.substring(url.lastIndexOf("/"));
    getDirectoryPath().then((value) {
      File f = File(value + "$extension");
      if (f.existsSync()) {
        // Navigator.push(context, MaterialPageRoute(builder: (context) {
        //   return PDFScreen(f.path);
        // }));
        // Get.to(PDFScreen(), arguments: [f.path]);
        Get.to(() => ReusablePDFViewer(
              localPdfPath: f.path,
            ));
        return;
      } else {
        downloadFile(url, "$value/$extension");
      }
    });
  }

  Future<String> getDirectoryPath() async {
    Directory appDocDirectory = await getApplicationDocumentsDirectory();

    Directory directory = await new Directory(appDocDirectory.path + '/' + 'dir').create(recursive: true);

    return directory.path;
  }

  Future downloadFile(String url, path) async {
    if (!_allowWriteFile) {
      requestWritePermission();
    }
    try {
      await dio.download(url, path, onReceiveProgress: (rec, total) {
        setState(() {
          isLoading = true;
          progress = ((rec / total) * 100).toStringAsFixed(0) + "%";
          print(progress);
          if (progress == "100%") {
            isLoading = false;
          }
        });
      });
      if (!isLoading) {
        var snackBar = SnackBar(
          content: Text('Downloaded, Tap again to Open'),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  requestWritePermission() async {
    if (await Permission.storage.request().isGranted) {
      setState(() {
        _allowWriteFile = true;
      });
    } else {}
  }
}

class PDFScreen extends StatelessWidget {
  // final String pathPDF = "";
  // PDFScreen(pathPDF);
  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    print('pdf path : brokerDataDetails.dart  :${Get.arguments[0]}');
    String pathPDF = Get.arguments[0];
    return PDFView(
      filePath: File(pathPDF).toString(),
    );
    // return SfPdfViewer.file(
    //   File(pathPDF),
    //   key: _pdfViewerKey,
    // );
  }
}
