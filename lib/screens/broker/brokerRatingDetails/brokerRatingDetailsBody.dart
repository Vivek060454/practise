import 'dart:convert';
import 'dart:io';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/broker_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/image_model.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/services/form1services.dart';

class Body extends StatefulWidget {
  const Body({Key? key}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  // ignore: non_constant_identifier_names
  double? locationRating, footFallRating, HIGRating, MIGRating, LIGRating;
  String? doctors;
  bool checkedRatingRadio1 = true;
  bool checkedRatingRadio2 = true;
  bool checkedRatingRadio3 = true;
  bool groupCheckedRatingRadio1 = false;
  bool groupCheckedRatingRadio2 = false;
  bool groupCheckedRatingRadio3 = false;
  String cameFrom = Get.arguments[0]??"";
  OfflineBrokerLocationModel offline = Get.arguments[1]??"";
  String form1Response = Get.arguments[2]??"";
  List<String> prefList = [];
  List<File> imageFile = Get.arguments[3]??[];
  File? pdfFile;

  List<ImageModel> imageModelList = Get.arguments[5]??[];
  List<String>? imageName;

  @override
  void initState() {
    pdfFile = Get.arguments[4];
    if (pdfFile == null || !(pdfFile is File) || (pdfFile as File).path.isEmpty) {
      pdfFile = null; // Ensure it's safely null if invalid
    } else {
      pdfFile = pdfFile as File;
    }
    imageName = List.filled(imageModelList.length, "");
    for (int i = 0; i < imageModelList.length; i++) {
      ImageModel image = imageModelList[i];
      if (image != null) {
        imageName?[i] = image.imageName??"";
      }
    }
    print(imageName);
    callPreference();
    super.initState();
  }

  callPreference() async {
    prefList = await UserPreferences.getDataList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 1,
      height: MediaQuery.of(context).size.height * 1,
      // decoration: boxDecoration(0.0),
      child: SingleChildScrollView(child: buildColumn()),
    );
  }

  Widget buildColumn() {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, left: 20.0, right: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildContainer1(),
          SizedBox(
            height: 15.0,
          ),
          buildContainer2(),
          SizedBox(
            height: 15.0,
          ),
          buildContainer3(),
          SizedBox(
            height: 15.0,
          ),
          buildContainer4(),
          SizedBox(
            height: 15.0,
          ),
          Padding(
            padding:
                EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.40),
            child: buildSubmitButton(),
          ),
          SizedBox(
            height: 10.0,
          ),
        ],
      ),
    );
  }

  Widget buildSubmitButton() {
    return InkWell(
        onTap: () {
          if (locationRating == null ||
              footFallRating == null ||
              HIGRating == null ||
              MIGRating == null ||
              LIGRating == null ||
              doctors == null) {
            var snackBar = SnackBar(
              content: Text("Please fill all the fields"),
              duration: Duration(seconds: 2),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            offline.b_rating_1 = locationRating?.toInt().toString()??"";
            offline.b_rating_2 = footFallRating?.toInt().toString()??"";
            offline.b_rating_3 = HIGRating?.toInt().toString()??"";
            offline.b_rating_4 = MIGRating?.toInt().toString()??"";
            offline.b_rating_5 = LIGRating?.toInt().toString()??"";
            offline.b_rating_6 = doctors;
            offline.l_created_by = prefList[0];
            sendDataToServer(
                offline, form1Response, imageFile, pdfFile, imageName??[]);
            // var snackBar = SnackBar(
            //   content: Text("To be implemented further"),
            //   duration: Duration(seconds: 2),
            // );
            // ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  Widget buildContainer1() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      // decoration: containerDecoration(),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0, top: 8.0, right: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question18,
          style: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Colors.black,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w800,
            fontSize: 17.0,
          ),),
            SizedBox(
              height: 20.0,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              itemPadding: EdgeInsets.only(left: 10.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                }
              },
              onRatingUpdate: (rating) {
                setState(() {
                  locationRating = rating;
                });
              },
            ),
            SizedBox(
              height: 15.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildContainer2() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0, top: 8.0, right: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question19,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            SizedBox(
              height: 20.0,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              allowHalfRating: true,
              itemPadding: EdgeInsets.only(left: 10.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                }
              },
              onRatingUpdate: (rating) {
                setState(() {
                  footFallRating = rating;
                });
              },
            ),
            SizedBox(
              height: 15.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildContainer3() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0, top: 8.0, right: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question20,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            SizedBox(
              height: 20.0,
            ),
            Text(question21,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            SizedBox(
              height: 10.0,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              allowHalfRating: true,
              itemPadding: EdgeInsets.only(left: 10.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                }
              },
              onRatingUpdate: (rating) {
                setState(() {
                  HIGRating = rating;
                });
              },
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(question22,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            SizedBox(
              height: 10.0,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              allowHalfRating: true,
              itemPadding: EdgeInsets.only(left: 10.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                }
              },
              onRatingUpdate: (rating) {
                setState(() {
                  MIGRating = rating;
                });
              },
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(question23,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            SizedBox(
              height: 10.0,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              allowHalfRating: true,
              itemPadding: EdgeInsets.only(left: 10.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                }
              },
              onRatingUpdate: (rating) {
                setState(() {
                  LIGRating = rating;
                });
              },
            ),
            SizedBox(
              height: 10.0,
            )
          ],
        ),
      ),
    );
  }

  Widget buildContainer4() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0, top: 8.0, right: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question24,
              style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white.withOpacity(0.7),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),),
            buildRadio("1-5", 1),
            buildRadio("5-10", 2),
            buildRadio("Above 10", 3),
          ],
        ),
      ),
    );
  }

  Row buildRadio(String text, int index) {
    return Row(
      children: [
        Radio(
          value: index == 1
              ? checkedRatingRadio1
              : index == 2
                  ? checkedRatingRadio2
                  : checkedRatingRadio3,
          groupValue: index == 1
              ? groupCheckedRatingRadio1
              : index == 2
                  ? groupCheckedRatingRadio2
                  : groupCheckedRatingRadio3,
          onChanged: (val) {
            setState(() {
              // Cast val to bool to avoid the type error
              bool value = val as bool;

              doctors = text; // Assuming 'text' is a variable declared elsewhere
              if (index == 1) {
                groupCheckedRatingRadio1 = value;
                groupCheckedRatingRadio2 = !value;
                groupCheckedRatingRadio3 = !value;
              } else if (index == 2) {
                groupCheckedRatingRadio1 = !value;
                groupCheckedRatingRadio2 = value;
                groupCheckedRatingRadio3 = !value;
              } else {
                groupCheckedRatingRadio1 = !value;
                groupCheckedRatingRadio2 = !value;
                groupCheckedRatingRadio3 = value;
              }
            });
          },

        ),
        Text(
          text,
          style: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Colors.black,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w800,
            fontSize: 17.0,
          ),
        )
      ],
    );
  }

  buildDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
              height: 100,
              decoration: BoxDecoration(
                  color: Colors.white70,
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

  void sendDataToServer(
      OfflineBrokerLocationModel offline,
      String form1response,
      List<File> imageFile,
      File? pdfFile,
      List<String> imageName) async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data to Server'
    );
    // buildDialog(context);
    List<OfflineBrokerLocationModel> offlineList = [];
    offlineList.add(offline);

    var response = await FormServices.addBrokerLocation(
        jsonEncode(offlineList),
        form1Response,
        imageFile,
        pdfFile,
        prefList[2],
        imageName);
    print(response.body);
    var jsonString = response.body;
    var jsonMap = jsonDecode(jsonString);
    print(jsonMap);
    var msg = jsonMap['msg'];
    var data = jsonMap['data'];
    if (msg == "SUCCESS") {
      var locationStatus = data[0]['locations'];
      var locationDetails = data[0]['location_details'];
      var locationForm1 = data[0]['form1checklistjson'];
      var locationSurveyBroker = data[0]['broker_survey'];
      setStatus(locationStatus);
      setDetails(locationDetails);
      setForm1(locationForm1);
      setBrokerSurvey(locationSurveyBroker);
    }
    if (response.statusCode == 200) {
      var snackBar = SnackBar(
        content: Text("Successfully Added"),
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
    Get.offAll(BrokerHome());
  }

  void setStatus(var locationStatus) async {
    final locationStatusBox = Boxes.getLocationStatus();
    final newLocation = LocationStatusHiveModel.fromJson(locationStatus);
    locationStatusBox.add(newLocation);
  }

  void setDetails(var locationDetails) async {
    final locationDetailsBox = Boxes.getLocationDetails();
    final newLocation = LocationDetailsHiveModel.fromJson(locationDetails);
    locationDetailsBox.add(newLocation);
  }

  void setForm1(var locationForm1) async {
    final locationForm1Box = Boxes.getForm1();
    var locationForm1Response = locationForm1[0];
    for (int i = 0; i < locationForm1Response.length; i++) {
      final locationForm1 = locationForm1Response[i].toJson();
      final newLocation = LocationForm1HiveModel.fromJson(locationForm1);
      locationForm1Box.add(newLocation);
    }
  }

  void setBrokerSurvey(var survey) async {
    final brokerSurveyDetailsBox = Boxes.getBrokerSurveyDetails();
    var brokerSurvey = survey[0];
    for (int i = 0; i < brokerSurvey.length; i++) {
      final location = brokerSurvey[i].toJson();
      final newLocation = BrokerSurveyDetailsHiveModel.fromJson(location);
      brokerSurveyDetailsBox.add(newLocation);
    }
  }
}
