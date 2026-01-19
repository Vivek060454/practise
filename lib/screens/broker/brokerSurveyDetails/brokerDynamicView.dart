import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/model/question_model.dart';
import 'package:wellness1/screens/broker/brokerFormCheckList/brokerFormDetails.dart';
import 'package:wellness1/services/form1services.dart';

class DynamicView extends StatefulWidget {
  const DynamicView({Key? key}) : super(key: key);

  @override
  _DynamicViewState createState() => _DynamicViewState();
}

class _DynamicViewState extends State<DynamicView> {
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
  List<int>? groupList;
  List<bool>? textBool;
  List<bool>? checkedBool;
  var checkedOptions;
  String? element;
  var newControllers, newErrorBool;
  List<int>? actualValidCheck;

  @override
  void initState() {
    super.initState();
    checkQuestion();
  }

  checkQuestion() async {
    var response;
    if (cameFrom == "Analyser") {
      response = await FormServices.getQuestionByRole("4");
      log('message$response');
    } else {
      response = await FormServices.getQuestionByRole("3");
    }
    print(response.body);
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
      responseResult = QuestionModel.fromJson(jsonMap);
      List<Datum> list = [];
      list = responseResult.data??[];
      questionModelList = list;
      int fillMax = getMaxOptionLength(questionModelList);
      subAnswer.clear();
      checkedOptions = List.generate(
        questionModelList.length,
            (index) => <bool>[], // Replace `bool` with the desired type for the inner list
      );

      // newControllers - dynamically assign to question with option length >= 1
      newControllers =
          List.generate(questionModelList.length, (index) =>  <bool>[]);
      // newErrorBool - dynamically check whether field is filled or not
      newErrorBool =
          List.generate(questionModelList.length, (index) =>  <bool>[]);
      // checkedBool for Foreground Decoration
      checkedBool = List.filled(questionModelList.length, false);
      // checkBoxBool for Question Type 7;
      checkBoxBool =
           List.generate(questionModelList.length, (index) =>  <bool>[]);
      // actualValidCheck to verify all answers are properly filled
      actualValidCheck = List.filled(questionModelList.length, 0);
      groupList = List.filled(questionModelList.length, 1);
      textBool = List.filled(questionModelList.length, false);
      errorBool = List.filled(questionModelList.length, false);
      for (int i = 0; i < questionModelList.length; i++) {
        TextEditingController controller = new TextEditingController();
        controllers.add(controller);
        if (cameFrom == "Analyser") {
          questionList.add(questionModelList.elementAt(i).question??"");
        }
        else {
          questionList.add(questionModelList.elementAt(i).bQuestion??"");
        }
        questionType.add(questionModelList.elementAt(i).questionType??"");
        List<String> options = [];
        String jsonS = questionModelList.elementAt(i).options??"";
        if (jsonS != null) {
          print(jsonS);
          var jsonObj = jsonDecode(jsonS) as List;
          options = List.from(jsonObj);
          groupList?[i] = options.length;
          //assigning new Controllers
          for(int j = 0; j < options.length; j++){
            TextEditingController controller = new TextEditingController();
            newControllers[i][j] = controller;
            newErrorBool[i][j] = false;
            if(questionType[i] == "7"){
              checkBoxBool[i][j] = false;
            }
          }
        } else {
          groupList?[i] = 0;
        }
      }
    }
    setState(() {});
  }

  int getMaxOptionLength(List<Datum> questionModelList){
    int max = 0;
    for(int query = 0; query < questionModelList.length; query++) {
      List<String> options = [];


      String jsonS = questionModelList
          .elementAt(query)
          .options??"";
      if (jsonS != null) {
        var jsonObj = jsonDecode(jsonS) as List;
        options = List.from(jsonObj);
        if(max < options.length){
          max = options.length;
        }
      }
    }
    return max;
  }

  @override
  Widget build(BuildContext context) {
    return questionModelList.length == 0
        ? Center(
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2.0,
            ),
          )
        : buildView();
  }

  Widget buildView() {
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: questionModelList.length + 1,
        itemBuilder: (context, index) {
          return index == questionModelList.length
              ? buildSubmitButton1()
              : Padding(
                  padding:
                      const EdgeInsets.only(left: 10.0, right: 10.0, top: 15.0),
                  child: Container(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 10.0, top: 5.0),
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: containerDecoration(),
                    foregroundDecoration: !checkedBool![index]
                        ? null
                        : BoxDecoration(color: Colors.blue.withOpacity(0.3)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 10.0),
                          child: Text(
                            questionList.elementAt(index),
                            style: TextStyle(
                              color: Colors.white,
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
                                    ? Container()
                                    : questionType[index] == "7"
                                        ? buildCheckBox(index)
                                        : buildRadioField(index),
                        SizedBox(
                          height: 10.0,
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.38),
                          child: InkWell(
                              onTap: () {
                                validateDetails(index);
                              },
                              child: Container(
                                width: 50.0,
                                height: 50.0,
                                decoration: boxDecoration(50.0),
                                child: Icon(Icons.check),
                              )),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                      ],
                    ),
                  ),
                );
        });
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
                for(int i = 0; i < (actualValidCheck?.length ??0); i++){
                  if(actualValidCheck?[i] == 0){
                    go = false;
                    break;
                  }
                }
                if(go){
                  Get.to(BrokerFormDetails(), arguments: ["Broker"]);
                }else{
                  var snackBar = SnackBar(content: Text("Please fill all details to proceed"), duration: Duration(seconds: 2),);
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: Container(
                width: 50.0,
                height: 50.0,
                decoration: boxDecoration(50.0),
                child: Icon(Icons.check),
              )),
        ),
      ],
    );
  }

  validateDetails(int index) {
    int valid = 0;
    if (!checkedBool![index]) {
      if (questionType[index] == "9") {
        if (textBool?[index] ?? false) {
          if (controllers[index].text == "") {
            valid = 1;
            errorBool?[index] = true;
          } else {
            errorBool?[index] = false;
            checkedBool?[index] = !checkedBool![index];
          }
        }
        else {
          int check = 0;
          for(int j = 0 ; j < newControllers[index].length; j++){
            if(newControllers[index][j] == null){
              break;
            }else{
              if(!(newControllers[index][j].text == "")){
                check = 1;
                break;
              }
            }
          }
          if(check == 0){
            valid = 1;
            var snackBar = SnackBar(
                content: Text("Please fill the Radio field above"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }else{
            checkedBool![index] = !checkedBool![index];
          }
        }
      }
      else if(questionType[index] == "7"){
        int cnt = 0;
        for(int j =0; j < newControllers[index].length &&
            newControllers[index][j] != null ; j++){
          if(newControllers[index][j].text != ""){
            cnt++;
          }
        }
        print("HELLO $cnt");
        if(cnt == 0){
          valid = 1;
          var snackBar = SnackBar(content: Text("Please check at least one checkBox"), duration: Duration(seconds: 2));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      }
      else {
        if(questionType[index] == "6"){
          int check = 0;
          for(int j = 0 ; j < newControllers[index].length; j++){
            if(newControllers[index][j] == null){
              break;
            }else{
              if(!(newControllers[index][j].text == "")){
                check = 1;
                break;
              }
            }
          }
          if(check == 0){
            valid = 1;
            var snackBar = SnackBar(
                content: Text("Please fill the Radio field above"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }else{
            checkedBool![index] = !checkedBool![index];
          }
        }
        else{
          int check = 0;
          for(int j = 0; j < newControllers[index].length; j++){
            if(newControllers[index][j] == null){
              break;
            }else{
              if(newControllers[index][j].text == ""){
                valid = 1;
                newErrorBool[index][j] = true;
                check = 1;
                break;
              }else{
                newErrorBool[index][j] = false;
              }
            }
          }
          if(check == 1){
            var snackBar = SnackBar(
                content: Text("Please fill this field"),
                duration: Duration(seconds: 2));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }else{
            checkedBool![index] = !checkedBool![index];
          }
        }
        // if (controllers[index].text == "") {
        //   errorBool[index] = true;
        //   if (questionType[index] == "6") {
        //     var snackBar = SnackBar(
        //       content: Text("Please fill this field"),
        //       duration: Duration(seconds: 1),
        //     );
        //     ScaffoldMessenger.of(context).showSnackBar(snackBar);
        //   }
        // }
        // else {
        //   errorBool[index] = false;
        //   checkedBool[index] = !checkedBool[index];
        // }
      }
      if(valid == 0){
        actualValidCheck![index] = 1;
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
                  readOnly: checkedBool?[i] ??false,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    errorText: newErrorBool[i][index] ? "Please fill this field" : null,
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
    List<String> options =[];
    String json = questionModelList.elementAt(i).options??'';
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
              setState(() { groupList?[i] = val as int;
                for(int j = 0; j < newControllers[i].length
                    && newControllers[i][j] != null; j++){
                  if(j == index){
                    newControllers[i][j].text = options[index];
                  }
                  else{
                    newControllers[i][j].text = " ";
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
                  if (val ?? false) {
                    for(int j = 0; j < options.length; j++){
                      if(checkBoxBool[i][j]){
                        cnt++;
                      }
                    }
                    print(cnt);
                    if(cnt < 5){
                      for(int j = 0; j < options.length; j++){
                        if(j == index){
                          newControllers[i][j].text = options[index];
                          checkBoxBool[i][j] = true;
                        }
                      }
                    }
                  }
                  else{
                    checkBoxBool[i][index] = false;
                    newControllers[i][index].text = "";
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
                    for(int j = 0; j < newControllers[i].length
                        && newControllers[i][j] != null; j++){
                      if(j == index){
                        newControllers[i][j].text = options[index];
                      }
                      else{
                        newControllers[i][j].text = " ";
                      }
                    }
                    element = options[index];
                    groupList?[i] = val as int;
                    textBool?[i] = checkSubList(i, subAnswers, element??"");
                    checkedOptions[i] = checkSubList1(i, subAnswers, element??"");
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
          print(checkedOptions[index]);
          return Padding(
            padding: EdgeInsets.only(left: 5.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: controllers[i],
                readOnly: checkedBool?[i] ??false,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                    errorText:( errorBool?[i]?? false) ? "Please fill this field" : null,
                    hintText: checkedOptions[i][index]),
              ),
            ),
          );
        });
  }
}
