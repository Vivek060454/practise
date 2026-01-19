import 'dart:convert';
import 'dart:core';
import 'package:another_flushbar/flushbar.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/loi_answer_model.dart';
import 'package:wellness1/screens/analyser/IntentForm/intent_form_controller.dart';
import 'package:wellness1/screens/analyser/IntentForm/intent_form_model.dart';
import 'package:wellness1/screens/analyser/IntentForm/intent_form_success_response_model.dart';
import 'package:wellness1/screens/analyser/IntentForm/send_email_response_model.dart';
import 'package:wellness1/services/form1services.dart';
import 'package:http/http.dart' as http;


class IntentFormScreen extends StatefulWidget {
  const IntentFormScreen({super.key});

  @override
  _IntentFormScreenState createState() => _IntentFormScreenState();
}

class _IntentFormScreenState extends State<IntentFormScreen> {
  final formKey = GlobalKey<FormState>();
  final intentFormController = Get.put(IntentFormController());
  final List<TextEditingController> _controllers = [];
  IntentFormModel? intentFormModel;
  LoiAnswerModel? loiAnswerModel;
  var groupCheckedForm1,
      groupCheckedForm2,
      checkedForm1,


      newErrorBool,
      qid,
      answerContainer;
  var editBox;
  int max = 2;
  int? index;
  bool _loading =false;
  List<Person> answerStore = [];
  List<UpdatePerson> updateAnswerStore = [];
  List<bool> checkPressed = [];
  List<String> questionId = [];
  List<String> remark = [];
  String id = Get.arguments[0]??"";
  String userId = Get.arguments[1]??"";
  String userEmailID = Get.arguments[2]??"";
  IntentFormSuccessModel? intentFormResponseModel;
  SendEmailResponseModel? sendEmailResponseModel;
  List<int> _selectedItems = [];
  bool evaluate = false;
  bool valid = false;
  TextEditingController emailController = TextEditingController();
  Map<String,String> map = <String,String>{};
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loading = true;
    intentFormResponseModel = IntentFormSuccessModel();
    intentFormModel = IntentFormModel();
    // print(id);

    fetchBookingDetailResponse();

    setState(() {});
  }

  fetchBookingDetailResponse() async {
    // print(id);
    var responseResult = IntentFormModel();
    http.Response response = await FormServices.getIntentForm();
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    responseResult = IntentFormModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      intentFormModel = responseResult;
      for(int i = 0 ; i < (intentFormModel?.data?.length ?? 0); i++){
        _controllers.add(TextEditingController());
      }
      getLOIAnswer(id);
      _loading = false;


      checkedForm1 =
          List.generate((intentFormModel?.data?.length ?? 0), (value) =>
              List.filled(max * 2, value));

      groupCheckedForm1 =
          List.generate(
              (intentFormModel?.data?.length ?? 0), (value) => List.filled(max * 2, -1));

      answerContainer =
          List.generate(
              (intentFormModel?.data?.length ?? 0), (value) => List.filled(max * 2, ''));

      for (int j = 0; j <  (intentFormModel?.data?.length ?? 0); j++) {
        for (int k = 0; k < 2 * max; k++) {
          if (k >= max) {
            checkedForm1[j][k] = 2;
            groupCheckedForm1[j][k] = -1;
          } else {
            checkedForm1[j][k] = k;
            groupCheckedForm1[j][k] = -1;
          }
        }
      }
      // print(checkedForm1);
      setState(() {});
    } else {
      redSnack("Something Went wrong");
    }
  }

  fillAnswerQuestionType1() {
    for (int i = 0; i <  (intentFormModel?.data?.length ?? 0); i++) {
      for (int index1 = 0; index1 <  (intentFormModel?.data?.length ?? 0); index1++) {
        String id = intentFormModel?.data?.elementAt(i).questionId ??"";
        // map['1']='2';

        map[loiAnswerModel?.data?[index1].questionId ??""] = loiAnswerModel?.data?[index1].id ??"";
        if (loiAnswerModel?.data?[index1].questionId.toString() == id){
          // map = Map.fromIterable(
          //     updateAnswerStore,
          //     key: (UpdatePerson k) => k.questionId.toString(),
          //     value: (UpdatePerson k) => k.id.toString();
          // );
          if(loiAnswerModel?.data?[index1].questionType == '1') {
            _controllers[i].text = loiAnswerModel?.data?[index1].answer ?? "";
            updateAnswerStore.add(UpdatePerson(
              id: loiAnswerModel?.data?[index1].id ??'',
              questionId: loiAnswerModel?.data?[index1].questionId ??"",
              question: loiAnswerModel?.data?[index1].question ??"",
              questionType: loiAnswerModel?.data?[index1].questionType ??'',
              answer: loiAnswerModel?.data?[index1].answer ??"",
              remark: '',
              locationId: loiAnswerModel?.data?[index1].locationId ??"",
              createdBy: loiAnswerModel?.data?[index1].createdBy??"",
              email: userEmailID,
            ));

            answerStore.add(Person(
                questionId: loiAnswerModel
                    ?.data?[index1].questionId ??"",
                answer:loiAnswerModel
                    ?.data?[index1].answer ??"",
                remark: "",
                createdBy: userId,
                locationId: id,
                email: userEmailID
            ));

          }else{

            _controllers[i].text = loiAnswerModel?.data?[index1].remark ?? "";

            if(loiAnswerModel?.data?[index1].answer == 'Yes'){
              groupCheckedForm1[i][0]=0;
            }else{
              groupCheckedForm1[i][1]=1;
            }
            updateAnswerStore.add(UpdatePerson(
              id: loiAnswerModel?.data?[index1].id??"",
              questionId: loiAnswerModel?.data?[index1].questionId ??'',
              question:  loiAnswerModel?.data?[index1].question ??'',
              questionType: loiAnswerModel?.data?[index1].questionType??"",
              answer: loiAnswerModel?.data?[index1].answer??'',
              remark:  loiAnswerModel?.data?[index1].remark??'',
              locationId:  loiAnswerModel?.data?[index1].locationId??"",
              createdBy:  loiAnswerModel?.data?[index1].createdBy??"",
              email: userEmailID,
            ));
            answerStore.add(Person(
                questionId:  loiAnswerModel?.data?[index1].questionId ??"",
                answer:  loiAnswerModel?.data?[index1].answer??"",
                remark:  loiAnswerModel?.data?[index1].remark??"",
                createdBy: userId,
                locationId: id,
                email: userEmailID));
          }



          // if (loiAnswerModel.data[index1].questionType == "2") {
          //
          //
          //   }
          // else {
          // }

          _selectedItems.add(i);
          setState(() {});
        } else {

        }
      }

    }
    // print(map);
    return;
  }

  String validateEmail(String value) {
    String pattern =
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?)*$";
    RegExp regex = RegExp(pattern);
    if (value == null || value.isEmpty || !regex.hasMatch(value))
      return 'Enter a valid email address';
    else
      return '';
  }




  void getLOIAnswer(String locationId) async {
    var responseResult = LoiAnswerModel();
    var response =
    await FormServices.getLOiAnswer(locationId);
    // print("responseee $response");
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    responseResult = LoiAnswerModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      loiAnswerModel = responseResult;
      if (responseResult.data != null) {
        // print(response.body);
        fillAnswerQuestionType1();
        _loading = false;
      } else {

      }
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        title: Text(
          "Intent Form",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 20.0,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: InkWell(
              onTap: () {
                // sendEmailtoServer(context);
                // print(jsonEncode(updateAnswerStore));
                  if(loiAnswerModel != null){
                    sendUpdateDataToServer();
                  }else if(answerStore.isNotEmpty){
                    sendDataToServer();
                  } else {
                  redSnack("FIll all The Answer");
                }
              },
              child: Icon(
                Icons.check,
                color: Colors.white,
                size: 30.0,
              ),
            ),
          )
        ],
      ),
      body: _loading
          ? Center(
        child: CircularProgressIndicator(
          color: Colors.black,
        ),
      )
          : ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: intentFormModel?.data?.length ??0,
          itemBuilder: (context, index1) {
            return Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              width: MediaQuery
                  .of(context)
                  .size
                  .width * 1,
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.6),
                        blurRadius: 10.0,
                        spreadRadius: 4.0)
                  ],
                  color: (_selectedItems.contains(index1))
                      ? Colors.grey.shade400
                      : Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 5.0, left: 25.0, right: 25.0),
                    child: Text(
                      intentFormModel?.data?[index1].question ??"",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.white.withValues(alpha: 0.7),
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
                  intentFormModel?.data?[index1].answer != null
                      ? Padding(
                    padding: const EdgeInsets.only(
                        top: 8.0, left: 25.0, right: 25.0),
                    child: Text(
                      intentFormModel?.data?[index1].answer ??"",
                      style: TextStyle(
                        color: Colors.green,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 14.0,
                      ),
                    ),
                  )
                      : Container(),
                  (intentFormModel?.data?[index1].questionType??0) == "2"
                      ? Padding(
                    padding: const EdgeInsets.only(
                        top: 0.0, left: 30.0, right: 100.0),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Radio<int>(
                                value: checkedForm1[index1][0],
                                groupValue: groupCheckedForm1[index1][0],
                                onChanged: (val) =>
                                (_selectedItems
                                    .contains(index1))
                                    ? null
                                    : setState(() {
                                  answerContainer = "Yes";
                                  evaluate = true;
                                  groupCheckedForm1[index1][0] =
                                      val;
                                  groupCheckedForm1[index1][1] =
                                      -1;


                                  // AnswerStore.add(answerContainer.toString());
                                })),
                            Text(
                              "yes",
                              style: TextStyle(
                                shadows: [
                                  BoxShadow(
                                      color: Colors.white
                                          .withValues(alpha: 0.7),
                                      blurRadius: 10.0,
                                      spreadRadius: 2.0)
                                ],
                                color: Colors.black,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 15.0,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Radio<int>(
                                value: checkedForm1[index1][1],
                                groupValue: groupCheckedForm1[index1][1],
                                onChanged: (val) =>
                                (_selectedItems
                                    .contains(index1))
                                    ? null
                                    : setState(() {
                                  answerContainer = "No";
                                  evaluate = true;
                                  groupCheckedForm1[index1][1] =
                                      val;
                                  groupCheckedForm1[index1][0] =
                                  -1;
                                  // AnswerStore.add(answerContainer.toString());
                                })),
                            Text(
                              "No",
                              style: TextStyle(
                                shadows: [
                                  BoxShadow(
                                      color: Colors.white
                                          .withValues(alpha: 0.7),
                                      blurRadius: 10.0,
                                      spreadRadius: 2.0)
                                ],
                                color: Colors.black,
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 15.0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                      : Container(),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 10.0, left: 15.0, right: 15),
                    child: (intentFormModel?.data?[index1].status??"") == "1"
                        ? TextField(
                      controller: _controllers[index1],
                      keyboardType: TextInputType.visiblePassword,
                      readOnly: (_selectedItems.contains(index1))
                          ? true
                          : false,
                      decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                width: 1, color: Color(0x451C1A1A)),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1.0),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                          hintText: (intentFormModel
                              ?.data?[index1].questionType ??"") ==
                              "1"
                              ? "Answer"
                              : "Remark"),
                    )
                        : Container(),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  (intentFormModel?.data?[index1].status??"") == "1"
                      ? Center(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(),
                        InkWell(
                            onTap: () {
                              setState(() {
                                if ((intentFormModel?.data?[index1].questionType??"") == "2") {
                                  if(loiAnswerModel == null){
                                    answerStore.add(Person(
                                        questionId: intentFormModel?.data?[index1].questionId??"",
                                        answer: answerContainer.toString(),
                                        remark: _controllers[index1]
                                            .text
                                            .toString(),
                                        createdBy: userId,
                                        locationId: id,
                                        email: userEmailID));
                                  }
                                  else{
                                    // print('type2${map[intentFormModel?.data?[index1].questionId ??""]}');
                                    updateAnswerStore.add(UpdatePerson(
                                      id:  map[(intentFormModel?.data?[index1].questionId ??"")] ??"",
                                      questionId: intentFormModel?.data?[index1].questionId ??"",
                                      question: intentFormModel?.data?[index1].question ??"",
                                      questionType: intentFormModel?.data?[index1].questionType ??"",
                                      answer:answerContainer.toString(),
                                      remark: _controllers[index1]
                                          .text
                                          .toString(),
                                      locationId: id,
                                      createdBy: userId,
                                      email: userEmailID,
                                    ));
                                  }

                                  if (evaluate) {
                                    if (!_selectedItems
                                        .contains(index1)) {
                                      setState(() {
                                        _selectedItems.add(index1);
                                        evaluate = false;
                                      });
                                    }
                                  } else {
                                    redSnack("Select one Option");
                                  }
                                }
                                else {
                                  if(loiAnswerModel == null){
                                    answerStore.add(Person(
                                        questionId: intentFormModel
                                            ?.data?[index1].questionId??"",
                                        answer: _controllers[index1]
                                            .text
                                            .toString(),
                                        remark: "",
                                        createdBy: userId,
                                        locationId: id,
                                        email: userEmailID
                                    ));
                                  }else{
                                    // print(map[intentFormModel?.data?[index1].questionId??""]);
                                    updateAnswerStore.add(UpdatePerson(
                                      id: map[(intentFormModel?.data?[index1].questionId ??"")]??"",
                                      questionId: intentFormModel?.data?[index1].questionId ??"",
                                      question: loiAnswerModel?.data?[index1].question ??"",
                                      questionType: loiAnswerModel?.data?[index1].questionType ??"",
                                      answer: _controllers[index1]
                                          .text
                                          .toString(),
                                      remark: '',
                                      locationId: id,
                                      createdBy: userId,
                                      email: userEmailID,
                                    ));
                                  }

                                  if (_controllers[index1]
                                      .text
                                      .isNotEmpty) {
                                    if (!_selectedItems
                                        .contains(index1)) {
                                      setState(() {
                                        // print(jsonEncode(answerStore));
                                        // print(jsonEncode(updateAnswerStore));
                                        _selectedItems.add(index1);
                                        // print(_selectedItems.length);
                                      });
                                    }
                                  } else {
                                    redSnack("Fill the Answer");
                                  }
                                }
                              });
                            },
                            child: Container(
                              width: 50.0,
                              height: 50.0,
                              decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                        color:
                                        Colors.grey.withValues(alpha: 0.6),
                                        blurRadius: 10.0,
                                        spreadRadius: 4.0)
                                  ],
                                  color: (_selectedItems.contains(index1))
                                      ? Colors.green
                                      : Colors.red,
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(15.0))),
                              child: Icon(Icons.check),
                            )),
                        (_selectedItems.contains(index1)) ?
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (_selectedItems.isEmpty) {
                                // print('12');
                                _selectedItems.remove(index1);
                                answerStore.removeWhere((item) =>
                                item.questionId ==
                                    (intentFormModel?.data?[index1].questionId??""));
                                updateAnswerStore.removeWhere((item) =>
                                item.questionId ==
                                    (intentFormModel?.data?[index1].questionId ??"")) ;
                              } else {
                                // print('1112');
                                _selectedItems.remove(index1);
                                answerStore.removeWhere((item) =>
                                item.questionId ==
                                    (intentFormModel?.data?[index1].questionId ??""));
                                updateAnswerStore.removeWhere((item) =>
                                item.questionId ==
                                    (intentFormModel?.data?[index1].questionId ??""));

                              }
                              // print(_selectedItems.length);
                              // print(jsonEncode(updateAnswerStore));
                              evaluate = true;
                            });

                            setState(() {});
                          },
                          child: Text('EDIT',
                              style: GoogleFonts.raleway(
                                  fontSize: 17,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline
                              )),
                        ) : Container()
                      ],
                    ),
                  )
                      : Container(),
                ],
              ),
            );
          }),
    );
  }

  sendEmailtoServer(BuildContext context){
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(builder: (BuildContext context, StateSetter setState) {
          return Wrap(
            children: [
              Container(
                padding: EdgeInsets.all(20),
                margin:  EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
                ),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          'Please enter the Email Id of the customer to whom the LOI should be sent.',
                          style: GoogleFonts.raleway(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          )),
                      Container(
                        margin: EdgeInsets.only(top: 18),
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.all(Radius.circular(10.0)),
                          color: Color(0xFFFDFDFD),
                        ),
                        child: TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  width: 1, color: Color(0x451C1A1A)),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(8.0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 1.0),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(8.0),
                              ),
                            ),
                            hintText: "Enter Email ID",
                            labelText: "Email ID",
                            labelStyle: TextStyle(
                              shadows: [
                                BoxShadow(
                                    color: Colors.white.withValues(alpha: 0.7),
                                    blurRadius: 10.0,
                                    spreadRadius: 2.0)
                              ],
                              color: Color(0xA40C0B0B),
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w600,
                              fontSize: 15.0,
                            ),
                            hintStyle: TextStyle(
                              shadows: [
                                BoxShadow(
                                    color: Colors.white.withValues(alpha: 0.7),
                                    blurRadius: 10.0,
                                    spreadRadius: 2.0)
                              ],
                              color: Color(0xA40C0B0B),
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w400,
                              fontSize: 15.0,
                            ),
                            // prefixIcon: Icon(
                            //   iconData,
                            //   size: 20.0,
                            // ),
                          ),
                        ),
                      ),
                      SizedBox(height: 17,),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(
                                  left: 15, right: 15, bottom: 15),
                              child: TextButton(
                                onPressed: () {
                                  Get.back();
                                  cancelConfirmation(context);
                                },
                                style: TextButton.styleFrom(
                                    minimumSize: Size(200, 45),
                                    //shadowColor: enableColor.withOpacity(0.3),
                                    //elevation: 14,
                                    padding: EdgeInsets.all(10),
                                    // backgroundColor: Color(0xff4CAF50),
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(color: Colors.red),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10)),
                                    )),
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                      color: Colors.red,
                                      fontSize: 15),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(
                                  left: 15, right: 15, bottom: 15),
                              child: TextButton(
                                onPressed: () {
                                  if (emailController.text.isNotEmpty) {
                                    sendEmailS(id, emailController.text);
                                    // Get.back();
                                  } else {
                                    redSnack('Enter Email ID');
                                  }
                                  //   var snackBar = SnackBar(
                                  //     content: Text("Enter Email ID"),
                                  //     duration: Duration(seconds: 2),
                                  //   );
                                  //   ScaffoldMessenger.of(context).showSnackBar(
                                  //       snackBar);
                                  // }
                                },
                                style: TextButton.styleFrom(
                                    minimumSize: Size(200, 45),
                                    //shadowColor: enableColor.withOpacity(0.3),
                                    //elevation: 14,
                                    padding: EdgeInsets.all(10),
                                    backgroundColor: Color(0xff4CAF50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10)),
                                    )),
                                child: Text(
                                  'Submit',
                                  style: TextStyle(fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                      color: Colors.white,
                                      fontSize: 15),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )

                    ]),
              ),
            ],
          );
        });
      },
    );
  }

  // sendEmailtoServer(BuildContext context) {
  //   return showDialog(
  //       context: context,
  //       builder: (context) {
  //         return Dialog(
  //           child: Container(
  //             width: 500,
  //             padding: EdgeInsets.all(10),
  //             decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 boxShadow: [
  //                   BoxShadow(
  //                     color: Color(0xFFABABAB).withValues(alpha: 0.7),
  //                     blurRadius: 4.0,
  //                     spreadRadius: 3.0,
  //                   ),
  //                 ],
  //                 borderRadius: BorderRadius.all(Radius.circular(10.0))),
  //             //height: 180,
  //             child: Column(
  //                 mainAxisSize: MainAxisSize.min,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Text(
  //                       'Please enter the Email Id of the customer to whom the LOI should be sent.',
  //                       style: GoogleFonts.raleway(
  //                         fontSize: 15,
  //                         color: Colors.black,
  //                         fontWeight: FontWeight.w400,
  //                       )),
  //                   Container(
  //                     margin: EdgeInsets.only(top: 7),
  //                     decoration: BoxDecoration(
  //                       borderRadius:
  //                       BorderRadius.all(Radius.circular(10.0)),
  //                       color: Color(0xFFFDFDFD),
  //                     ),
  //                     child: TextFormField(
  //                       controller: emailController,
  //                       validator: (value) {
  //                         if (value.isEmpty || !RegExp(
  //                             r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(
  //                             value)) {
  //                           return "Enter Correct Email Address";
  //                         } else {
  //                           return null;
  //                         }
  //                       },
  //                       keyboardType: TextInputType.text,
  //                       decoration: InputDecoration(
  //                         enabledBorder: OutlineInputBorder(
  //                           borderSide: BorderSide(
  //                               width: 1, color: Color(0x451C1A1A)),
  //                           borderRadius: const BorderRadius.all(
  //                             const Radius.circular(8.0),
  //                           ),
  //                         ),
  //                         focusedBorder: OutlineInputBorder(
  //                           borderSide: BorderSide(width: 1.0),
  //                           borderRadius: const BorderRadius.all(
  //                             const Radius.circular(8.0),
  //                           ),
  //                         ),
  //                         hintText: "Enter Email ID",
  //                         labelText: "Email ID",
  //                         labelStyle: TextStyle(
  //                           shadows: [
  //                             BoxShadow(
  //                                 color: Colors.white.withValues(alpha: 0.7),
  //                                 blurRadius: 10.0,
  //                                 spreadRadius: 2.0)
  //                           ],
  //                           color: Color(0xA40C0B0B),
  //                           fontFamily: "Sofia",
  //                           fontWeight: FontWeight.w600,
  //                           fontSize: 15.0,
  //                         ),
  //                         hintStyle: TextStyle(
  //                           shadows: [
  //                             BoxShadow(
  //                                 color: Colors.white.withValues(alpha: 0.7),
  //                                 blurRadius: 10.0,
  //                                 spreadRadius: 2.0)
  //                           ],
  //                           color: Color(0xA40C0B0B),
  //                           fontFamily: "Sofia",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 15.0,
  //                         ),
  //                         // prefixIcon: Icon(
  //                         //   iconData,
  //                         //   size: 20.0,
  //                         // ),
  //                       ),
  //                     ),
  //                   ),
  //                   SizedBox(height: 10,),
  //                   Row(
  //                     children: [
  //                       Expanded(
  //                         child: Container(
  //                           margin: EdgeInsets.only(
  //                               left: 15, right: 15, bottom: 15),
  //                           child: TextButton(
  //                             onPressed: () {
  //                               Get.back();
  //                               cancelConfirmation(context);
  //                             },
  //                             child: Text(
  //                               'Cancel',
  //                               style: TextStyle(fontWeight: FontWeight.w500,
  //                                   fontFamily: 'Inter',
  //                                   color: Colors.red,
  //                                   fontSize: 15),
  //                             ),
  //                             style: TextButton.styleFrom(
  //                                 minimumSize: Size(200, 45),
  //                                 //shadowColor: enableColor.withOpacity(0.3),
  //                                 //elevation: 14,
  //                                 padding: EdgeInsets.all(10),
  //                                 // backgroundColor: Color(0xff4CAF50),
  //                                 shape: RoundedRectangleBorder(
  //                                   side: BorderSide(color: Colors.red),
  //                                   borderRadius: BorderRadius.all(
  //                                       Radius.circular(10)),
  //                                 )),
  //                           ),
  //                         ),
  //                       ),
  //                       Expanded(
  //                         child: Container(
  //                           margin: EdgeInsets.only(
  //                               left: 15, right: 15, bottom: 15),
  //                           child: TextButton(
  //                             onPressed: () {
  //                               if (emailController.text.isNotEmpty) {
  //                                 sendEmailS(id, emailController.text);
  //                               } else {
  //                                 var snackBar = SnackBar(
  //                                   content: Text("Enter Email ID"),
  //                                   duration: Duration(seconds: 2),
  //                                 );
  //                                 ScaffoldMessenger.of(context).showSnackBar(
  //                                     snackBar);
  //                               }
  //                             },
  //                             child: Text(
  //                               'Submit',
  //                               style: TextStyle(fontWeight: FontWeight.w500,
  //                                   fontFamily: 'Inter',
  //                                   color: Colors.white,
  //                                   fontSize: 15),
  //                             ),
  //                             style: TextButton.styleFrom(
  //                                 minimumSize: Size(200, 45),
  //                                 //shadowColor: enableColor.withOpacity(0.3),
  //                                 //elevation: 14,
  //                                 padding: EdgeInsets.all(10),
  //                                 backgroundColor: Color(0xff4CAF50),
  //                                 shape: RoundedRectangleBorder(
  //                                   borderRadius: BorderRadius.all(
  //                                       Radius.circular(10)),
  //                                 )),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   )
  //
  //                 ]),
  //           ),
  //           backgroundColor: Colors.transparent,
  //         );
  //       });
  // }

  cancelConfirmation(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              width: 500,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFABABAB).withValues(alpha: 0.7),
                      blurRadius: 4.0,
                      spreadRadius: 2.0,
                    ),
                  ],
                  borderRadius: BorderRadius.all(Radius.circular(10.0))),
              //height: 180,
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 10,),
                    Text('Are You Sure You Want Cancel?',
                        style: GoogleFonts.raleway(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        )),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 15, right: 15, bottom: 15),
                            child: TextButton(
                              onPressed: () {
                                Get.back();
                                sendEmailtoServer(context);
                              },
                              style: TextButton.styleFrom(
                                  minimumSize: Size(200, 45),
                                  //shadowColor: enableColor.withOpacity(0.3),
                                  //elevation: 14,
                                  padding: EdgeInsets.all(10),
                                  // backgroundColor: Color(0xff4CAF50),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(color: Colors.red),
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(10)),
                                  )),
                              child: Text(
                                'NO',
                                style: TextStyle(fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: Colors.red,
                                    fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(
                                left: 15, right: 15, bottom: 15),
                            child: TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Get.back();
                                // Get.back();
                              },
                              style: TextButton.styleFrom(
                                  minimumSize: Size(200, 45),
                                  //shadowColor: enableColor.withOpacity(0.3),
                                  //elevation: 14,
                                  padding: EdgeInsets.all(10),
                                  backgroundColor: Color(0xff4CAF50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(10)),
                                  )),
                              child: Text(
                                'YES',
                                style: TextStyle(fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: Colors.white,
                                    fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )

                  ]),
            ),
          );
        });
  }


  void sendEmailS(String locationId, String emailId) async {
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Email',
        title: "Please Wait....");
    var responseResult = SendEmailResponseModel();
    var response =
    await FormServices.sendPdfToEmail(locationId, emailId);
    // print("responseee $response");
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    // print(jsonMap);
    responseResult = SendEmailResponseModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      // print(response.body);
      // answerStore.clear();
      sendEmailResponseModel = responseResult;
      if (responseResult.success == 'Message has been sent') {
        Get.back();
        Get.back();
        Get.back();
        greenSnack('Success');

        // Flushbar(
        //   borderRadius: BorderRadius.circular(4),
        //   margin: const EdgeInsets.all(10),
        //   flushbarPosition: FlushbarPosition.TOP,
        //   backgroundColor: Colors.green,
        //   message: 'Success',
        //   duration: const Duration(seconds: 2),
        // ).show(context).then((value) { Get.back();Get.back();Get.back();});
      } else {
        Get.back();
        redSnack('Failed');
        // Flushbar(
        //   borderRadius: BorderRadius.circular(4),
        //   margin: const EdgeInsets.all(10),
        //   flushbarPosition: FlushbarPosition.TOP,
        //   backgroundColor: Colors.red,
        //   message: 'Failed',
        //   duration: const Duration(seconds: 3),
        // ).show(context).then((value) => Get.back());


      }
    } else {
      Flushbar(
        borderRadius: BorderRadius.circular(4),
        margin: const EdgeInsets.all(10),
        flushbarPosition: FlushbarPosition.TOP,
        backgroundColor: Colors.red,
        message: 'Something went wrong',
        duration: const Duration(seconds: 3),
      ).show(context).then((value) => Get.back());

      // var snackBar = SnackBar(
      //   content: Text("Something went wrong"),
      //   duration: Duration(seconds: 2),
      // );
      // ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    // Get.back();
  }

  void sendDataToServer() async {
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data',
        title: "Please Wait....");
    var responseResult = IntentFormSuccessModel();
    var response =
    await FormServices.getIntentFormResponse(jsonEncode(answerStore));
    // print("responseee $response");
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    // print(jsonMap);
    responseResult = IntentFormSuccessModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      // print(response.body);
      answerStore.clear();
      intentFormResponseModel = responseResult;
      if (responseResult.msg == "success") {
        // var snackBar = SnackBar(
        //   content: Text("Success"),
        //   duration: Duration(seconds: 2),
        // );
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        Get.back();
        greenSnack('success');
        sendEmailtoServer(context);
      } else {
        // print(responseResult.msg);
        Get.back();
        // var snackBar = SnackBar(
        //   content: Text("Failed"),
        //   duration: Duration(seconds: 2),
        // );
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        redSnack(responseResult.msg ??"");
        // Get.back();
      }
    } else {
      Get.back();
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

    }
    // Get.back();
  }

  void sendUpdateDataToServer() async {
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data',
        title: "Please Wait....");
    var responseResult = IntentFormSuccessModel();
    var response =
    await FormServices.sendUpdateLOIForm(updateAnswerStore,id,userId);
    // print("responseee ${response.body}");
    var jsonString = response.body;
    var jsonMap = json.decode(jsonString);
    // print(jsonMap);
    responseResult = IntentFormSuccessModel.fromJson(jsonMap);
    if (response.statusCode == 200) {
      // print(response.body);
      answerStore.clear();
      updateAnswerStore.clear();
      intentFormResponseModel = responseResult;
      if (responseResult.msg == "success") {
        Get.back();
        greenSnack('success');
        // var snackBar = SnackBar(
        //   content: Text("Success"),
        //   duration: Duration(seconds: 2),
        // );
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        // Get.back();
        sendEmailtoServer(context);
      } else {
        // print(responseResult.msg);
        Get.back();
        // var snackBar = SnackBar(
        //   content: Text("Failed"),
        //   duration: Duration(seconds: 2),
        // );
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        redSnack(responseResult.msg??"");

      }
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back();
    }
    // Get.back();
  }


}


class Person {
  String? questionId, answer, remark, createdBy, locationId, email;

  Person({this.questionId,
    this.answer,
    this.remark,
    this.createdBy,
    this.locationId, this.email});

  Map toJson() =>
      {
        'question_id': questionId,
        'answer': answer,
        'remark': remark,
        'created_by': createdBy,
        'location_id': locationId,
        'email': email
      };
}

class UpdatePerson {
  String? id,questionId, question,questionType,answer, remark, locationId,createdBy, email;

  UpdatePerson({
    this.id,
    this.questionId,
    this.question,
    this.questionType,
    this.answer,
    this.remark,
    this.locationId,
    this.createdBy,
    this.email});

  Map toJson() =>
      { 'id': id,
        'question_id': questionId,
        'question': question,
        'question_type': questionType,
        'answer': answer,
        'remark': remark,
        'location_id': locationId,
        'created_by': createdBy,
        'email': email
      };
}
