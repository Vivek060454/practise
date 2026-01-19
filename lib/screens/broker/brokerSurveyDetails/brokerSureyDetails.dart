import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:wellness1/constraints/theme.dart';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:wellness1/model/answer_model.dart';
import 'package:wellness1/model/offline_analyser_survey_model.dart';
import 'package:wellness1/model/sub_answer_model.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/model/question_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/broker/brokerFormCheckList/brokerFormDetails.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/services/form1services.dart';

class BrokerSurveyDetails extends StatefulWidget {
  const BrokerSurveyDetails({Key? key}) : super(key: key);
  static String routeName = "/brokerSurveyDetails";

  @override
  _BrokerSurveyDetailsState createState() => _BrokerSurveyDetailsState();
}

class _BrokerSurveyDetailsState extends State<BrokerSurveyDetails> {
  String id = Get.arguments[2]??"";
  String cameFrom = Get.arguments[0]??"";
  OfflineBrokerLocationModel offline = Get.arguments[1]??OfflineBrokerLocationModel();
  var jsonString, jsonMap;
  var responseResult = QuestionModel();
  List<Datum> questionModelList = [];
  List<String> questionList = [];
  List<String> questionType = [];
  List<String> subAnswer = [];
  List<dynamic> textList = [];
  //controllers forcefully assigned for Type 9 Sub Text Field
  List<TextEditingController> controllers = [];
  // errorBool list forcefully assigned for Type 9 Sub Text Field
  List<bool>? errorBool;
  // checkBoxBool for Question Type 7
  var checkBoxBool;
  // ratingValue for Question Type 11
  List<int>? ratingValue;
  // maxRatingValue for Question Type 11
  List<int>? maxRatingValue;
  // minRatingValue for Question Type 11
  List<int>? minRatingValue;
  // questionIdContainer for containing Question Id
  List<String> questionIdContainer = [];
  List<int>? groupList;
  List<bool>? textBool;
  List<bool>? checkedBool;
  var checkedOptions;
  String? element;
  var newControllers, newErrorBool;
  List<int>? actualValidCheck;
  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int max = 100;
  List<AnswerModel> answerModelList = [];
  double locationRating = 0, brokerRating = 0;
  List<String> prefList = [];

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments.length >= 3) {
      cameFrom = Get.arguments[0] ?? ''; // Provide default empty string
      offline = Get.arguments[1] ?? OfflineBrokerLocationModel(); // Ensure a default object
      id = Get.arguments[2]?.toString() ?? ''; // Convert to string & handle null
    } else {
      // Handle the case where arguments are missing
      cameFrom = '';
      offline = OfflineBrokerLocationModel();
      id = '';
    }
    checkQuestion();
  }

  checkQuestion() async {
    prefList = await UserPreferences.getDataList();
    var response;
    if (cameFrom == "Analyser") {
      response = await FormServices.getQuestionByRole("4");
    } else {
      response = await FormServices.getQuestionByRole("3");
    }
    log(response.body);
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
      responseResult = QuestionModel.fromJson(jsonMap);
      List<Datum> list = [];
      list = responseResult.data??[];
      questionModelList = list;
      int fillMax = getMaxOptionLength(questionModelList);
      subAnswer.clear();
      checkedOptions =
          List.generate(questionModelList.length, (value) => []);
      // newControllers - dynamically assign to question with option length >= 1
      newControllers =
          List.generate(questionModelList.length, (index) => List.filled(fillMax, TextEditingController()));
      // newErrorBool - dynamically check whether field is filled or not
      newErrorBool =
          List.generate(questionModelList.length, (index) => List.filled(fillMax, false));
      // checkedBool for Foreground Decoration
      checkedBool = List.filled(questionModelList.length, false);
      // checkBoxBool for Question Type 7;
      checkBoxBool =
          List.generate(questionModelList.length, (index) => List.filled(fillMax, false));
      // actualValidCheck to verify all answers are properly filled
      actualValidCheck = List.filled(questionModelList.length, 0);
      // ratingValue For Question Type 11
      ratingValue = List.filled(questionModelList.length, 0);
      // maxRatingValue For Question Type 11
      maxRatingValue = List.filled(questionModelList.length, 100);
      // minRatingValue For Question Type 11
      minRatingValue = List.filled(questionModelList.length, 0);
      groupList = List.filled(questionModelList.length, 1);
      textBool = List.filled(questionModelList.length, false);
      errorBool = List.filled(questionModelList.length, false);
      for (int i = 0; i < questionModelList.length; i++) {
        TextEditingController controller = new TextEditingController();
        controllers.add(controller);
        if (cameFrom == "Analyser") {
          questionList.add(questionModelList.elementAt(i).question??"");
        } else {
          questionList.add(questionModelList.elementAt(i).bQuestion??'');
        }
        questionType.add(questionModelList.elementAt(i).questionType??"");
        questionIdContainer.add(questionModelList[i].qId??"");
        List<String> options = [];
        String jsonS = questionModelList.elementAt(i).options??'';
        if (jsonS != null && jsonS.trim().isNotEmpty) {
          log("jsonS//$jsonS");

          try {
            var jsonObj = jsonDecode(jsonS) as List;
            options = List.from(jsonObj);
            groupList?[i] = options.length;

            // Ensure `newControllers[i]` is initialized properly
            if (newControllers.length <= i) {
              newControllers.add([]);
            }

            for (int j = 0; j < options.length; j++) {
              if (newControllers[i].length > j) {
                newControllers[i][j] = TextEditingController();
              } else {
                newControllers[i].add(TextEditingController());
              }

              // Initialize error bool
              if (newErrorBool.length <= i) {
                newErrorBool.add([]);
              }
              if (newErrorBool[i].length > j) {
                newErrorBool[i][j] = false;
              } else {
                newErrorBool[i].add(false);
              }

              // Checkbox handling for type "7"
              if (questionType[i] == "7") {
                if (checkBoxBool.length <= i) {
                  checkBoxBool.add([]);
                }
                if (checkBoxBool[i].length > j) {
                  checkBoxBool[i][j] = false;
                } else {
                  checkBoxBool[i].add(false);
                }
              }
            }

            // Fill remaining slots up to `fillMax`
            for (int j = options.length; j < fillMax; j++) {
              if (newControllers[i].length > j) {
                newControllers[i][j] = TextEditingController();
              } else {
                newControllers[i].add(TextEditingController());
              }
            }
          } catch (e) {
            log("Error decoding jsonS at index $i: $e");
          }
        } else {
          groupList?[i] = 0;
        }

      }
    }

    setState(() {});
  }

  int getMaxOptionLength(List<Datum> questionModelList) {
    int max = 0;
    for (int query = 0; query < questionModelList.length; query++) {
      List<String> options = [];
      String? jsonS = questionModelList.elementAt(query).options;
      if (jsonS != null) {
        var jsonObj = jsonDecode(jsonS) as List;
        options = List.from(jsonObj);
        if (max < options.length) {
          max = options.length;
        }
      }
    }
    return max;

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: Scaffold(
          backgroundColor: Colors.white,
          key: _scaffoldKey,
          appBar: buildAppBar(),
          body: Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height * 1,
            // decoration: boxDecoration(0.0),
            child: questionModelList.length == 0
                ? Center(
                    child: CircularProgressIndicator(
                      color: Colors.black,
                      strokeWidth: 2.0,
                    ),
                  )
                : buildView(),
          ),
        ),
      ),
    );
  }

  Widget buildView() {
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: questionModelList.length + 1,
        itemBuilder: (context, index) {
          return index == questionModelList.length
              ? buildSubmitButton1()
              : Container(
                padding: const EdgeInsets.only(
                    left: 10.0, right: 10.0, top: 5.0),
                width: MediaQuery.of(context).size.width * 0.9,
                margin: EdgeInsets.only(right: 15,top: 8,left: 15,bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ]),
                foregroundDecoration: !(checkedBool?[index]??false)
                    ? null
                    : BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    color: Colors.blue.withOpacity(0.3)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5.0, left: 10.0),
                      child: Text(
                        (index < questionList.length) ? questionList[index] : "No question found",
                        // questionList.elementAt(index),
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
                          fontSize: 18.0,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    questionType[index] == "10" ||
                            questionType[index] == "2"
                        ? buildTextField(index)
                        : questionType[index] == "9"
                            ? buildRadioWithText(index)
                            : questionType[index] == "11"
                                ? buildSliderView(index)
                                : questionType[index] == "7"
                                    ? buildCheckBox(index)
                                    : buildRadioField(index),
                    SizedBox(
                      height: 10.0,
                    ),
                    Center(
                      child: InkWell(
                          onTap: () {
                            validateDetails(index);
                          },
                          child: Container(
                            width: 50.0,
                            height: 50.0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.green,
                                boxShadow: [
                            BoxShadow(
                            color: Colors.greenAccent.withOpacity(0.3),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                          ]
                            ),
                            child: Icon(Icons.check),
                          )),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                  ],
                ),
              );
        });
  }

  Widget buildSliderView(int index) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child: Slider(
            value: ratingValue?[index].toDouble() ?? 0.0,
            onChanged: (val) {
              if (!checkedBool![index]) {
                ratingValue?[index] = val.toInt();
                setState(() {});
              }
            },
            min: 0.0,
            max: maxRatingValue?[index].toDouble()??0.0,
            activeColor: Colors.blue,
            inactiveColor: Colors.grey,
          ),
        ),

        Container(
            height: 30,
            width: 30,
            child: Center(
                child: Text(
              ratingValue?[index].toString()??"",
              style: TextStyle(color: Colors.black),
            ))),
      ],
    );
  }

  Widget buildSubmitButton1() {
    return Column(
      children: [
        SizedBox(
          height: 15.0,
        ),
        Padding(
          padding:
              EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.00),
          child: InkWell(
              onTap: () {
                bool go = true;
                for (int i = 0; i < (actualValidCheck?.length??0); i++) {
                  if (!checkedBool![i]) {
                    go = false;
                    break;
                  }
                }
                if (go) {
                  if (cameFrom == "Analyser") {
                    _displayRatingDialog(context);
                  } else {
                    offline.brokerSurvey = jsonEncode(answerModelList);
                    offline.l_percentage = "0";
                    Get.to(BrokerFormDetails(),
                        arguments: ["Broker", offline, null, null, null]);
                  }
                } else {
                  var snackBar = SnackBar(
                    content: Text("Please fill all details to proceed"),
                    duration: Duration(seconds: 2),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  // TODO
                  // _scaffoldKey.currentState.showSnackBar(snackBar);
                }
              },
              child: Container(
                width: 50.0,
                height: 50.0,
                decoration: boxDecoration(50.0),
                child: Icon(Icons.check),
              )),
        ),
        SizedBox(height: 15,)
      ],
    );
  }

  validateDetails(int index) {
    int valid = 0;
    if (!(checkedBool?[index] ??false)) {
      if (questionType[index] == "9") {
        if (textBool?[index]??false) {
          int check = 0;
          List<SubAnswerModel> subAnswerModelList = [];
          //print(questionModelList.elementAt(index).optionsWithLevel2);
          print(checkedOptions[index].length);
          for (int j = 0; j < checkedOptions[index].length; j++) {
            if (newControllers[index][j] == null) {
              print("G");
              break;
            } else {
              if (newControllers[index][j].text == "") {
                print("H");
                valid = 1;
                newErrorBool[index][j] = true;
                check = 1;
                break;
              } else {
                SubAnswerModel subAnswerModel = SubAnswerModel(subAnsLabel:checkedOptions[index][j],subAns: newControllers[index][j].text );
                // subAnswerModel.setSubAnswerLabel = checkedOptions[index][j];
                // subAnswerModel.setSubAnswer = newControllers[index][j].text;
                subAnswerModelList.add(subAnswerModel);
                newErrorBool[index][j] = false;
              }
            }
          }
          if (check == 1) {
            var snackBar = SnackBar(
                content: Text("Please fill this field"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            // TODO
            //_scaffoldKey.currentState.showSnackBar(snackBar);
          } else {
            AnswerModel answerModel = AnswerModel();
            answerModel.setQId = questionIdContainer[index];
            answerModel.setAnswer = controllers[index].text;
            answerModel.setType = questionType[index];
            answerModel.setListAnswers = subAnswerModelList;
            answerModelList.add(answerModel);
            checkedBool?[index] = !(checkedBool?[index]??false);
          }
        } else {
          int check = 0;
          if (controllers[index].text != "") {
            check = 1;
          }
          if (check == 0) {
            valid = 1;
            var snackBar = SnackBar(
                content: Text("Please fill the Radio field above"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            // TODO
            //_scaffoldKey.currentState.showSnackBar(snackBar);
          } else {
            AnswerModel answerModel = AnswerModel();
            answerModel.setQId = questionIdContainer[index];
            answerModel.setAnswer = controllers[index].text;
            answerModel.setType = questionType[index];
            answerModel.setListAnswers = null;
            answerModelList.add(answerModel);
            checkedBool?[index] = !checkedBool![index];
          }
        }
      }
      else if (questionType[index] == "7") {
        String ans = "";
        int cnt = 0;
        for (int j = 0;
            j < newControllers[index].length &&
                newControllers[index][j] != null;
            j++) {
          if (newControllers[index][j].text != "") {
            if (ans == "") {
              ans += newControllers[index][j].text;
            } else {
              ans += "," + newControllers[index][j].text;
            }
            cnt++;
          }
        }
        if (cnt == 0) {
          valid = 1;
          var snackBar = SnackBar(
              content: Text("Please check at least one checkBox"),
              duration: Duration(seconds: 2));
           ScaffoldMessenger.of(context).showSnackBar(snackBar);
           // TODO
          //_scaffoldKey.currentState.showSnackBar(snackBar);
        } else {
          AnswerModel answerModel = AnswerModel();
          answerModel.setAnswer = ans;
          answerModel.setQId = questionIdContainer[index];
          answerModel.setType = questionType[index];
          answerModel.setListAnswers = null;
          answerModelList.add(answerModel);
          checkedBool?[index] = !checkedBool![index];
        }
      }
      else if (questionType[index] == "11") {
        int valid = 0;
        if (ratingValue?[index] == 0) {
          valid = 1;
        } else {
          max -= ratingValue?[index]??0;
          for (int j = 0; j < questionModelList.length; j++) {
            if (j != index && !checkedBool![j]) {
              maxRatingValue?[j] = max;
              ratingValue?[j] = 0;
            }
          }
        }
        if (valid == 1) {
          var snackBar = SnackBar(
              content: Text("Please fill this field"),
              duration: Duration(seconds: 2));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          // TODO
          //_scaffoldKey.currentState.showSnackBar(snackBar);
        } else {
          AnswerModel answerModel = AnswerModel();
          answerModel.setListAnswers = null;
          answerModel.setType = questionType[index];
          answerModel.setQId = questionIdContainer[index];
          answerModel.setAnswer = ratingValue?[index].toString()??"";
          answerModelList.add(answerModel);
          checkedBool?[index] = !(checkedBool?[index]??false);
        }
      }
      else {
        if (questionType[index] == "6") {
          String ans = "";
          int check = 0;
          for (int j = 0; j < newControllers[index].length; j++) {
            if (newControllers[index][j] == null) {
              break;
            } else {
              if (!(newControllers[index][j].text == "")) {
                ans = newControllers[index][j].text;
                check = 1;
                break;
              }
            }
          }
          if (check == 0) {
            valid = 1;
            var snackBar = SnackBar(
                content: Text("Please fill the Radio field above"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            // TODO
            //_scaffoldKey.currentState.showSnackBar(snackBar);
          } else {
            AnswerModel answerModel = AnswerModel();
            answerModel.setQId = questionIdContainer[index];
            answerModel.setType = questionType[index];
            answerModel.setAnswer = ans;
            answerModel.setListAnswers = null;
            answerModelList.add(answerModel);
            checkedBool?[index] = !(checkedBool?[index]??false);
          }
        } else {
          int check = 0;
          for (int j = 0; j < newControllers[index].length; j++) {
            if (newControllers[index][j] == null) {
              break;
            } else {
              if (newControllers[index][j].text.trim() == "") {
                valid = 1;
                newErrorBool[index][j] = true;
                check = 1;
                break;
              } else {
                newErrorBool[index][j] = false;
                break;
              }
            }
          }

          if (check == 1) {
            var snackBar = SnackBar(
                content: Text("Please fill this field"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            // TODO
            //_scaffoldKey.currentState.showSnackBar(snackBar);
          } else {
            List<String> options = [];
            String json = questionModelList.elementAt(index).options??"";
            var jsonObj = jsonDecode(json) as List;
            options = List.from(jsonObj);
            List<SubAnswerModel> list = [];
            for (int j = 0; j < options.length; j++) {
              SubAnswerModel subAnswerModel = SubAnswerModel(subAnsLabel:options[j],subAns:newControllers[index][j].text  );
              // subAnswerModel.setSubAnswerLabel = options[j];
              // subAnswerModel.setSubAnswer = newControllers[index][j].text;
              list.add(subAnswerModel);
            }
            AnswerModel answerModel = AnswerModel();
            answerModel.setQId = questionIdContainer[index];
            answerModel.setAnswer = null;
            answerModel.setType = questionType[index];
            answerModel.setListAnswers = list;
            answerModelList.add(answerModel);
            checkedBool?[index] = !(checkedBool?[index]??false);
          }
        }
      }
      if (valid == 0) {
        actualValidCheck?[index] = 1;
      }
    }
    setState(() {});
  }

  Widget buildTextField(int i) {
    List<String> options = [];
    String json = questionModelList.elementAt(i).options??"";
    var jsonObj = jsonDecode(json) as List;
    options = List.from(jsonObj);
    return ListView.builder(
      shrinkWrap: true,
      physics: ClampingScrollPhysics(),
      itemCount: options.length,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 5.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: TextField(
                  controller: newControllers[i][index],
                  readOnly: checkedBool?[i] ?? false,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                      errorText: newErrorBool[i][index]
                          ? "Please fill this field"
                          : null,
                      //errorText: errorBool[i] ? "Please fill this field" : null,
                      hintText: options[index]),
                ),
              ),
            ),
            SizedBox(
              height: 10.0,
            )
          ],
        );
      },
    );
  }

  Widget buildRadioField(int i) {
    List<String> options = [];
    String json = questionModelList.elementAt(i).options??"";
    var jsonObj = jsonDecode(json) as List;
    options = List.from(jsonObj);
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: options.length,
        itemBuilder: (context, index) {
          return RadioListTile(
            value: index,
            groupValue: groupList?[i],
            onChanged: (val) {
              setState(() {
                if (!checkedBool![i]) {
                  groupList?[i] = val as int;
                  for (int j = 0;
                      j < newControllers[i].length &&
                          newControllers[i][j] != null;
                      j++) {
                    if (j == index) {
                      newControllers[i][j].text = options[index];
                    } else {
                      newControllers[i][j].text = "";
                    }
                  }
                }
                //controllers[i].text = options[index];
                //print(controllers[i].text);
              });
            },
            title: Text(options[index]),
          );
        });
  }

  Widget buildCheckBox(int i) {
    List<String> options = [];
    String json = questionModelList.elementAt(i).options??"";
    var jsonObj = jsonDecode(json) as List;
    options = List.from(jsonObj);
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: options.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              value: checkBoxBool[i][index],
              onChanged: (val) {
                int cnt = 0;
                setState(() {
                  if (!checkedBool![i]) {
                    if (val??false) {
                      for (int j = 0; j < options.length; j++) {
                        if (checkBoxBool[i][j]) {
                          cnt++;
                        }
                      }
                      print(cnt);
                      if (cnt < 5) {
                        for (int j = 0; j < options.length; j++) {
                          if (j == index) {
                            newControllers[i][j].text = options[index];
                            checkBoxBool[i][j] = true;
                          }
                        }
                      }
                    } else {
                      checkBoxBool[i][index] = false;
                      newControllers[i][index].text = "";
                    }
                  }
                });
              },
            ),
            title: Text(options[index]),
          );
        });
  }

  Widget buildRadioWithText(int i) {
    List<dynamic> subAnswers = [];
    String j = questionModelList.elementAt(i).optionsWithLevel2??"";
    subAnswers = json.decode(j);

    List<String> options = [];
    String js = questionModelList.elementAt(i).options??"";
    var jsonObj = jsonDecode(js) as List;
    options = List.from(jsonObj);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.builder(
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
            itemCount: options.length,
            itemBuilder: (context, index) {
              return RadioListTile(
                value: index,
                groupValue: groupList?[i],
                onChanged: (val) {
                  setState(() {
                    if (!checkedBool![i]) {
                      controllers[i].text = options[index];
                      element = options[index];
                      groupList?[i] = val as int;
                      textBool?[i] = checkSubList(i, subAnswers, element??"");
                      checkedOptions[i] = checkSubList1(i, subAnswers, element??"");
                    }
                  });
                },
                title: Text(options[index]),
              );
            }),
        !textBool![i] ? Container() : buildTextField1(i),
      ],
    );
  }

  bool checkSubList(int index, List subList, String option) {
    List<dynamic> subString = [];
    for (int i = 0; i < subList.length; i++) {
      if (subList.elementAt(i).values.elementAt(0) == option) {
        subString = subList.elementAt(i).values.elementAt(1);
        if (subString.length != 0)
          return true;
        else
          return false;
      }
    }
    return false;
  }

  List<dynamic> checkSubList1(int index, List subList, String option) {
    List<dynamic> subString = [];
    subString.clear();
    for (int i = 0; i < subList.length; i++) {
      if (subList.elementAt(i).values.elementAt(0) == option) {
        subString = subList.elementAt(i).values.elementAt(1);
        return subString;
      }
    }
    return [];
  }

  Widget buildTextField1(int i) {
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: checkedOptions[i].length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(left: 5.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: newControllers[i][index],
                //controller: controllers[i],
                readOnly: checkedBool?[i] ??false,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                    errorText: newErrorBool[i][index]
                        ? "Please fill this field"
                        : null,
                    //errorText: errorBool[i] ? "Please fill this field" : null,
                    hintText: checkedOptions[i][index]),
              ),
            ),
          );
        });
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text(
        "Survey Details",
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
      backgroundColor:Color(0xff4CAF50),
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
              borderRadius: BorderRadius.circular(15),
              color: Colors.white70,
            ),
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
                      Text('Rate this Location ?',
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
                            locationRating = rating;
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
                      Text('Rate the Broker ?',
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
                            brokerRating = rating;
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
                  child: new Text('Submit'),
                  onPressed: () {
                    if (brokerRating != 0 && locationRating != 0) {
                      Get.back();
                      OfflineAnalyserSurveyModel offlineAnalyser =
                          OfflineAnalyserSurveyModel(lId: id,userId:prefList[0],ratingForB:brokerRating.toInt().toString(),ratingForL:locationRating.toInt().toString(),
                          lPercentageAnalyser: "0",analyserSurvey: jsonEncode(answerModelList),invites: "NF",lAction: "2",selectedDate: "NF",selectedTime: "NF"
                          );
                      // offlineAnalyser.setLId = id;
                      // offlineAnalyser.setUserId = prefList[0];
                      // offlineAnalyser.setRatingBroker =
                      //     brokerRating.toInt().toString();
                      // offlineAnalyser.setRatingLocation =
                      //     locationRating.toInt().toString();
                      // offlineAnalyser.setPercentage = "0";
                      // offlineAnalyser.setAnalyserSurvey =
                      //     jsonEncode(answerModelList);
                      // offlineAnalyser,etAction = "2";
                      // offlineAnalyser.setDate = "NF";
                      // offlineAnalyser.setTime = "NF";
                      sendAnalyserDataToServer(offlineAnalyser);
                    }
                  })
            ],
          );
        });
  }

  void sendAnalyserDataToServer(
      OfflineAnalyserSurveyModel offlineAnalyser) async {
    buildDialog(context);
    List<OfflineAnalyserSurveyModel> offlineList = [];
    offlineList.add(offlineAnalyser);
    print(jsonEncode(offlineList));
    var response =
        await FormServices.addAnalyserSurvey(jsonEncode(offlineList), "");
    Get.back();
    if (response.statusCode == 200) {
      var jsonString = response.body;
      var jsonMap = jsonDecode(jsonString);
      print(jsonMap);
      var snackBar = SnackBar(
        content: Text("Data Sent To Server"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // TODO
      //_scaffoldKey.currentState.showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Something Went Wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // TODO
      //_scaffoldKey.currentState.showSnackBar(snackBar);
      Get.back(result: false);
    }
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
                      child: Text(cameFrom == "Broker"
                          ? 'Go to Home'
                          : 'Go to Dashboard'),
                      onPressed: () {
                        if (cameFrom == "Broker") {
                          Get.offAll(BrokerHome());
                        } else {
                          Get.back(result: true);
                          Get.back(result: false);
                        }
                      }),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate ?? false;
  }
}
