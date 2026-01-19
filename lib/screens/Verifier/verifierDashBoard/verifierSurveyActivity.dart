import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/verifier_survey_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/services/form1services.dart';

class VerifierSurveyActivity extends StatefulWidget {
  const VerifierSurveyActivity({super.key});

  @override
  _VerifierSurveyActivityState createState() => _VerifierSurveyActivityState();
}

class _VerifierSurveyActivityState extends State<VerifierSurveyActivity> {
  String id = Get.arguments[0]??"";
  List<TextEditingController> controllers = [];
  List<int> ratingList = [];
  List<bool> errorBool = [];
  List<String> prefList = [];
  bool inProcess=false;

  @override
  void initState() {
    inProcess = true;
    setDetails();
    super.initState();
  }

  void setDetails() async {
    prefList = await UserPreferences.getDataList();
    for (int i = 0; i < 9; i++) {
      TextEditingController textEditingController = TextEditingController();
      controllers.add(textEditingController);
      errorBool.add(false);
      if (i == 0 || i == 1) {
        ratingList.add(0);
      }
    }
    inProcess = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        appBar: buildAppBar(context),
        body: SizedBox(
            height: MediaQuery.of(context).size.height * 1,
            width: MediaQuery.of(context).size.width * 1,
            child: inProcess
                ? CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2.0)
                : SingleChildScrollView(child: buildScreen())),
      ),
    );
  }

  Widget buildScreen() {
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10.0, top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildQuestionAnsView("Payback Month  :", 0,"Payback"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView("Capex (In Lacs)  :", 1,"Capex"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView("Margin (%)  :", 2,"Margin"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView("Number of Staff  :", 3,"No. of Staff"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView(
              "Business Projected in first Month (in Lakhs) :", 4,"Business"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView("Business Projected in 6 Months (in Lakhs) ", 5,"Business"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView(
              "Business Projected in 12 Months (in Lakhs) ", 6,"Business"),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView(
              "Business Projected in 60 Months (in Lakhs) ", 7,"Business"
              ""),
          SizedBox(
            height: 10.0,
          ),
          buildRatingView("Brand Communication Rating (1 To 5)  :", 0),
          SizedBox(
            height: 10.0,
          ),
          buildRatingView("Business Potential Rating (1 To 5)  :", 1),
          SizedBox(
            height: 10.0,
          ),
          buildQuestionAnsView("Comments  :", 8,"Comment"),
          SizedBox(
            height: 10.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [buildSubmitButton()],
          ),
          SizedBox(
            height: 10.0,
          ),
        ],
      ),
    );
  }

  Widget buildQuestionAnsView(String question, int index,String hint) {
    return Container(
      margin: EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width * 1,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFABABAB).withOpacity(0.7),
            blurRadius: 4.0,
            spreadRadius: 3.0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 10, right: 10, left: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$question",
              style: TextStyle(color: Colors.black, fontSize: 17.0),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: controllers[index],
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                errorText: errorBool[index] ? "Please fill this field" : null,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 1,color: Color(0x451C1A1A)),
                  borderRadius: const BorderRadius.all(
                    const Radius.circular(8.0),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 1.0),
                  borderRadius: const BorderRadius.all(
                    const Radius.circular(8.0),
                  ),
                ),
                hintText:  hint,
               labelText:  hint,
                labelStyle: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Color(0xA40C0B0B),
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ) ,
                hintStyle:  TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Color(0xA40C0B0B),
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w400,
                  fontSize: 15.0,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRatingView(String question, int index) {
    return Container(
      margin: EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width * 1,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFABABAB).withOpacity(0.7),
            blurRadius: 4.0,
            spreadRadius: 3.0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 10, right: 10, left: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$question",
              style: TextStyle(color: Colors.black, fontSize: 17.0),
            ),
            SizedBox(
              height: 10,
            ),
            RatingBar.builder(
              initialRating: 0.0,
              itemPadding: EdgeInsets.only(left: 5.0),
              itemCount: 5,
              itemBuilder: (context, i) {
                switch (i) {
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
                  ratingList[index] = rating.toInt();
                });
              },
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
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
          fontWeight: FontWeight.w800,
          fontSize: 18.0,
        ),
      ),
    );
  }

  Widget buildSubmitButton() {
    return InkWell(
        onTap: () {
          validateData();
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  void validateData() {
    setState(() {
      int validate = 0;
      for (int i = 0; i < controllers.length; i++) {
        if (controllers[i].text == "") {
          validate = 1;
          errorBool[i] = true;
        } else {
          errorBool[i] = false;
        }
      }

      for (int i = 0; i < ratingList.length; i++) {
        if (ratingList[i] == 0) {
          validate = 1;
        }
      }

      if (validate == 1) {
        var snackBar = SnackBar(
          content: Text("Please fill all details to proceed"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else {
        VerifierSurveyModel verifierSurveyModel = VerifierSurveyModel(createdAt: getCurrentTime(),locationId:id,
        createdBy: prefList[0],comments: controllers[8].text,paybackMonth: controllers[0].text,capex:  controllers[1].text,
          margin: controllers[2].text,noOfStaff: controllers[3].text,businessProjection1: controllers[4].text,
          businessProjection6: controllers[5].text,businessProjection12: controllers[6].text,businessProjection60: controllers[7].text,
          ratingBrandCommunication: ratingList[0].toString(),ratingBusinessPotential: ratingList[1].toString()
        );
        // verifierSurveyModel.setCreatedAt = getCurrentTime();
        // verifierSurveyModel.setLid = id;
        // verifierSurveyModel.setCreatedBy = prefList[0];
        // verifierSurveyModel.setComments = controllers[8].text;
        // verifierSurveyModel.setPaybackMonth = controllers[0].text;
        // verifierSurveyModel.setCapex = controllers[1].text;
        // verifierSurveyModel.setMargin = controllers[2].text;
        // verifierSurveyModel.setStaff = controllers[3].text;
        // verifierSurveyModel.setBusiness1 = controllers[4].text;
        // verifierSurveyModel.setBusiness6 = controllers[5].text;
        // verifierSurveyModel.setBusiness12 = controllers[6].text;
        // verifierSurveyModel.setBusiness60 = controllers[7].text;
        // verifierSurveyModel.setRatingComm = ratingList[0].toString();
        // verifierSurveyModel.setRatingPotential = ratingList[1].toString();
        sendDataToServer(verifierSurveyModel);
      }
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

  void sendDataToServer(VerifierSurveyModel verifierSurveyModel) async {
    buildDialog(context);
    var response = await FormServices.addVerifierSurvey(verifierSurveyModel);
    Get.back();
    if (response.statusCode == 200) {
      try {
        print(response.body);
        var snackBar = SnackBar(
          content: Text("Successfully Added"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        Get.back(result: true);
      } catch (e) {
        printError();
      }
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

  Future<bool> _onBackPressed() async {
    bool shouldNavigate=await showDialog(
        context: context,
        builder: (context) => AlertDialog(
                title: Text('Back'),
                content: Text("All data will be lost"),
                actions: <Widget>[
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Go to Dashboard'),
                      onPressed: () {
                        Get.back(result: true);
                        Get.back(result: false);
                      }),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate ?? false;
  }
}
