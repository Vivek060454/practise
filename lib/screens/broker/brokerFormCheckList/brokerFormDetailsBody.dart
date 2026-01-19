import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/form1_response_model.dart';
import 'package:wellness1/model/offline_form1_response_model.dart';
import 'package:wellness1/model/form1_model.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/broker/brokerImageDetails/brokerImageDetails.dart';
import 'package:wellness1/services/form1services.dart';

class Body extends StatefulWidget {
  const Body({Key? key}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  String cameFrom = Get.arguments[0]??"";
  OfflineBrokerLocationModel offlineModel = Get.arguments[1]??OfflineBrokerLocationModel();
  List<Form1Model>? _forms;
  List<OfflineForm1ResponseModel> offlineList = [];
  bool _loading=false;
  String c = "Hello";
  List<String> questionList = [];
  List<String> secondaryQuestionList = [];
  var newQuestionList;
  var groupCheckedForm1,
      checkedForm1,
      controllers,
      checkedContainer,
      answerContainer;
  int max = 0;
  List<String> prefList = [];

  String id = Get.arguments[3]??"";
  @override
  void initState() {
    super.initState();
    _loading = true;
    callQuestion();
  }

  callQuestion() async {
    prefList = await UserPreferences.getDataList();
    List<Form1Model> _form = await FormServices.getForm1Questions();
    setState(() {
      _forms = _form;
      _loading = false;
      for (int a = 0; a < (_forms?.length ??0); a++) {
        Form1Model model = _forms?[a] ?? Form1Model(); // Provide a fallback instance

        String json = model.questionJson??"";
        questionList.clear();
        if (json != null) {
          var jsonObj = jsonDecode(json) as List;
          questionList = List.from(jsonObj);
          if (max < questionList.length) {
            max = questionList.length;
          }
        }
      }
      newQuestionList = List.generate((_forms?.length??0), (index) => List.filled(max, ''));
      for (int x = 0; x < (_forms?.length ??0); x++) {
        Form1Model model = _forms?[x] ?? Form1Model();
        String json = model.questionJson??"";
        secondaryQuestionList.clear();
        if (json != null) {
          var jsonObj = jsonDecode(json) as List;
          secondaryQuestionList = List.from(jsonObj);
          for (int y = 0; y < secondaryQuestionList.length; y++) {
            newQuestionList[x][y] = secondaryQuestionList[y];
          }
        }
      }
      // checkedForm1 = List.generate(_forms.length, (value) => List(max * 2));
      // groupCheckedForm1 =
      //     List.generate(_forms.length, (value) => List(max * 2));
      // controllers = List.generate(_forms.length, (value) => List(max));
      // checkedContainer = List.generate(_forms.length, (value) => List(max));
      // answerContainer = List.generate(_forms.length, (value) => List(max * 2));

      checkedForm1 = List.generate((_forms?.length ??0), (value) => List.filled(max * 2, value));
      groupCheckedForm1 =
          List.generate((_forms?.length ??0), (value) => List.filled(max * 2, -1));
      controllers = List.generate((_forms?.length ??0), (value) => List.filled(max, TextEditingController()));
      checkedContainer = List.generate((_forms?.length ??0), (value) => List.filled(max, false));
      answerContainer = List.generate((_forms?.length ??0), (value) => List.filled(max * 2, ''));

      for (int j = 0; j < (_forms?.length ??0); j++) {
        for (int k = 0; k < 2 * max; k++) {
          if (k >= max) {
            checkedForm1[j][k] = 2;
            groupCheckedForm1[j][k] = -1;
          } else {
            checkedContainer[j][k] = false;
            checkedForm1[j][k] = 1;
            groupCheckedForm1[j][k] = -1;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _loading
        ? Center(
            child: CircularProgressIndicator(
              color: Colors.black,
            ),
          )
        : Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height * 1,
            // decoration: boxDecoration(0.0),
            child: buildListView(),
          );
  }

  Widget buildListView() {
    return ListView.builder(
        itemCount: (_forms?.length ??0),
        itemBuilder: (context, index) {
          Form1Model model = _forms?[index]?? Form1Model();
          String json = model.questionJson ??"";
          questionList.clear();
          if (json != null) {
            var jsonObj = jsonDecode(json) as List;
            questionList = List.from(jsonObj);
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 1,
                height: 50.0,
                padding: EdgeInsets.only(left: 15.0),
                // decoration: containerDecoration(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "${model.id}.  ",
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
                    Text(
                      "${model.name}",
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
              ),
              ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: questionList.length,
                  itemBuilder: (context, index1) {
                    var textEditingControllers = TextEditingController();
                    controllers[index][index1] = textEditingControllers;
                    return Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(10),
                      foregroundDecoration: !checkedContainer[index][index1]
                          ? null
                          : BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15.0)),
                              color: Colors.blue.withOpacity(0.3)),
                      width: MediaQuery.of(context).size.width * 1,
                      decoration: BoxDecoration(
                    boxShadow: [
                    BoxShadow(
                    color: Colors.grey.withOpacity(0.6),
                      blurRadius: 10.0,
                      spreadRadius: 4.0)
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15.0))),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 5.0, left: 25.0, right: 25.0),
                            child: Text(
                              "${alphabets.elementAt(index1)}. ${newQuestionList[index][index1]}",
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
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 0.0, left: 30.0, right: 80.0),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Radio<int>(
                                        value: checkedForm1[index][index1],
                                        groupValue: groupCheckedForm1[index]
                                            [index1],
                                        onChanged: (val) {
                                          setState(() {
                                            if (!checkedContainer[index]
                                                [index1]) {
                                              answerContainer[index]
                                                  [index1 * 2] = "Yes";
                                              groupCheckedForm1[index]
                                                  [index1] = val;
                                            }
                                          });
                                        }),
                                    Text("yes",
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
                                        fontSize: 15.0,
                                      ),),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Radio<int>(
                                        value: checkedForm1[index]
                                            [index1 + max],
                                        groupValue: groupCheckedForm1[index]
                                            [index1],
                                        onChanged: (val) {
                                          setState(() {
                                            if (!checkedContainer[index]
                                                [index1]) {
                                              answerContainer[index]
                                                  [index1 * 2] = "No";
                                              groupCheckedForm1[index]
                                                  [index1] = val;
                                            }
                                          });
                                        }),
                                    Text("No",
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
                                        fontSize: 15.0,
                                      ),),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 5.0, left: 15.0, right: 15),
                            child: TextField(
                              controller: controllers[index][index1],
                              keyboardType: TextInputType.visiblePassword,
                              readOnly: checkedContainer[index][index1],
                              decoration: InputDecoration(
                                  hintText: !checkedContainer[index][index1]
                                      ? "Remarks"
                                      : answerContainer[index]
                                          [(index1 * 2) + 1]),
                            ),
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          Center(
                            child: InkWell(
                                onTap: () {
                                  setState(() {
                                    if (answerContainer[index][index1 * 2] !=
                                        '') {
                                      if (!checkedContainer[index][index1]) {
                                        checkedContainer[index][index1] =
                                            !checkedContainer[index][index1];
                                        answerContainer[index]
                                                [(index1 * 2) + 1] =
                                            controllers[index][index1].text;
                                        Form1ResponseModel form1 = Form1ResponseModel(question: newQuestionList[index][index1] ??'',response: answerContainer[index][(index1 * 2)],
                                        remark: answerContainer[index][(index1 * 2) + 1]

                                        );
                                        // form1.setQuestion =
                                        //     newQuestionList[index][index1] ??'';
                                        // form1.setResponse =
                                        //     answerContainer[index]
                                        //         [(index1 * 2)];
                                        // form1.setRemark =
                                        //     answerContainer[index]
                                        //         [(index1 * 2) + 1];
                                        OfflineForm1ResponseModel offline =
                                            OfflineForm1ResponseModel(form1QuestionId: model.id,responseJson:  jsonEncode(form1.toJson()),
                                            userId: prefList[0],createdAt: getCurrentTime(),locationId: cameFrom == "Analyser"?Get.arguments[3]??"":'',
                                              locationDetailId: cameFrom == "Analyser"?Get.arguments[4]??"":'',
                                            );
                                        // offline.setForm1QuestionId = model.id;
                                        // offline.setResponseJson =
                                        //     jsonEncode(form1.toJson());
                                        // offline.setUserId = prefList[0];
                                        // offline.setCreatedAt =
                                        //     getCurrentTime();
                                        // if (cameFrom == "Analyser") {
                                        //   offline.setLocationId =
                                        //       Get.arguments[3];
                                        //   offline.setLocationDetailId =
                                        //       Get.arguments[4];
                                        // }
                                        // print(offline.getCreatedAt);
                                        offlineList.add(offline);
                                        print(jsonEncode(offlineList));
                                        checkCondition();
                                      }
                                    } else {
                                      var snackBar = SnackBar(
                                        content: Text(
                                            "Please fill all the fields to proceed"),
                                        elevation: 10.0,
                                        duration: Duration(seconds: 2),
                                      );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(snackBar);
                                    }
                                  });
                                },
                                child: Container(
                                  width: 50.0,
                                  height: 50.0,
                                  decoration: boxDecoration(50.0),
                                  child: Icon(Icons.check),
                                )),
                          ),
                        ],
                      ),
                    );
                  }),
            ],
          );
        });
  }

  String getCurrentTime() {
    String time = "";
    time += DateTime.now().year.toString();
    time += "-";
    time += DateTime.now().month.toString();
    time += "-";
    time += DateTime.now().day.toString();
    time += " ";
    if (DateTime.now().hour < 10) {
      time += "0";
    }
    time += DateTime.now().hour.toString();
    time += ":";
    if (DateTime.now().minute < 10) {
      time += "0";
    }
    time += DateTime.now().minute.toString();
    time += ":";
    if (DateTime.now().second < 10) {
      time += "0";
    }
    time += DateTime.now().second.toString();
    return time;
  }

  BoxDecoration containerDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(0.0),
      color: Colors.grey.shade900,
    );
  }

  checkCondition() {
    int? i;
    for (int a = 0; a < (_forms?.length ??0); a++) {
      Form1Model model = _forms?[a] ?? Form1Model();
      String json = model.questionJson??"";
      questionList.clear();
      if (json != null) {
        var jsonObj = jsonDecode(json) as List;
        questionList = List.from(jsonObj);
      }
      for (int k = 0; k < questionList.length; k++) {
        if (answerContainer[a][k * 2] == null ||
            checkedContainer[a][k] == false) {
          i = -1;
          break;
        }
      }
    }

    if (i != -1) {
      if (cameFrom == "Analyser") {
        sendDataToServer(jsonEncode(offlineList));
      } else if (cameFrom == "Broker") {
        Get.to(BrokerImageDetails(),
            arguments: ["Broker", offlineModel, jsonEncode(offlineList)]);
      }
    }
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

  void sendDataToServer(String jsonOffline) async {
    buildDialog(context);
    var response = await FormServices.addForm1Data(jsonOffline);
    Get.back();
    if (response.statusCode == 200) {
      log('message${response.body}');
      var snackBar = SnackBar(
        content: Text("Added"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: false);
    }
  }
}
