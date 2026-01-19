import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/screens/broker/brokerFormCheckList/brokerFormDetails.dart';
import 'package:wellness1/screens/broker/brokerSurveyDetails/brokerDynamicView.dart';

class Body extends StatefulWidget {
  const Body({Key? key}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  bool error1 = false,
      error2 = false,
      error3 = false,
      error4 = false,
      error5 = false,
      error6 = false,
      error7 = false,
      error8 = false;
  bool error9 = false,
      error10 = false,
      error11 = false,
      error12 = false,
      error13 = false,
      error14 = false,
      error15 = false,
      error16 = false;
  bool error17 = false;

  int groupValueForarray1 = -1;
  int groupValueForarray2 = -2;
  int groupValueForarray3 = -3;
  int groupValueForarray4 = -4;
  int groupValueForarray5 = -5;
  int groupValueForarray6 = -6;
  int groupValueForarray7 = -7;
  int groupValueForarray8 = -8;
  int groupValueForarray9 = -9;

  bool checked1 = false;
  bool checked2 = false;
  bool checked3 = false;
  bool checked4 = false;
  bool checked5 = false;
  bool checked6 = false;
  bool checked7 = false;
  bool checked8 = false;
  bool checked9 = false;
  bool checked10 = false;
  bool checked11 = false;
  bool checked12 = false;
  bool checked13 = false;
  bool checked14 = false;
  bool checked15 = false;
  bool checked16 = false;
  bool checked17 = false;

  String radioText1 = "",
      radioText2 = "",
      radioText3 = "",
      radioText4 = "",
      radioText5 = "",
      radioText6 = "",
      radioText7 = "";
  String radioText8 = "", radioText9 = "", radioText10 = "";
  bool otlaYes = false, toiletYes = false;

  List<String> checkList =[];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 19; i++) {
      checkList.insert(i, " ");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();
  TextEditingController controller3 = TextEditingController();
  TextEditingController controller4 = TextEditingController();
  TextEditingController controller5 = TextEditingController();
  TextEditingController controller9 = TextEditingController();
  TextEditingController controller10 = TextEditingController();
  TextEditingController controller13 = TextEditingController();
  TextEditingController controller15 = TextEditingController();
  TextEditingController controller17 = TextEditingController();

  Widget buildColumn() {
    return Padding(
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.00),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer1(context, "Rs.", question1),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer11(context, "Sqft", question2),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer12(context, "Feet", question3),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer13(context, "Steps", question4),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer14(context, "Feet", question5),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer2(context, array1, question6),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer3(context, array2, question7),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer4(context, array3, question8),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer15(context, "Feet", question9),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer16(context, "Feet", question10),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer5(context, array4, question11),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer6(context, array5, question12),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer7(context, array6, question13),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer8(context, array7, question14),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer9(context, array8, question15),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer10(context, array9, question16),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildContainer17(context, "Remarks", question17),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: buildCompleteSubmitButton()),
            ],
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
        ],
      ),
    );
  }

  Widget buildContainer(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.30,
        child: Container(
          decoration: containerDecoration(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 20.0,
              ),
              SizedBox(
                height: 20.0,
              ),
              SizedBox(
                height: 50.0,
              ),
              buildSubmitButton()
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration containerDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(15.0),
      color: Colors.grey.shade900,
    );
  }

  buildContainer1(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked1
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField1(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton1(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField1(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller1,
          readOnly: checked1,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error1 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton1() {
    return InkWell(
        onTap: () {
          if (controller1.text == "" || controller1.text == " ") {
            setState(() {
              if (!error1) {
                error1 = !error1;
              }
            });
          } else {
            if (!checked1) {
              setState(() {
                if (error1) {
                  error1 = !error1;
                }
                checked1 = !checked1;
                checkList[0] = controller1.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer11(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked2
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField2(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton2(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField2(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller2,
          readOnly: checked2,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error2 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton2() {
    return InkWell(
        onTap: () {
          if (controller2.text == "" || controller1.text == " ") {
            setState(() {
              if (!error2) {
                error2 = !error2;
              }
            });
          } else {
            if (!checked2) {
              setState(() {
                if (error2) {
                  error2 = !error2;
                }
                checked2 = !checked2;
                checkList[1] = controller2.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer12(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked3
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField3(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton3(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField3(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller3,
          readOnly: checked3,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error3 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton3() {
    return InkWell(
        onTap: () {
          if (controller3.text == "" || controller3.text == " ") {
            setState(() {
              if (!error3) {
                error3 = !error3;
              }
            });
          } else {
            if (!checked3) {
              setState(() {
                if (error3) {
                  error3 = !error3;
                }
                checked3 = !checked3;
                checkList[2] = controller3.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer13(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked4
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField4(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton4(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField4(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller4,
          readOnly: checked4,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error4 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton4() {
    return InkWell(
        onTap: () {
          if (controller4.text == "" || controller4.text == " ") {
            setState(() {
              if (!error4) {
                error4 = !error4;
              }
            });
          } else {
            if (!checked4) {
              setState(() {
                if (error4) {
                  error4 = !error4;
                }
                checked4 = !checked4;
                checkList[3] = controller4.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer14(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked5
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField5(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton5(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField5(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller5,
          readOnly: checked5,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error5 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton5() {
    return InkWell(
        onTap: () {
          if (controller5.text == "" || controller5.text == " ") {
            setState(() {
              if (!error5) {
                error5 = !error5;
              }
            });
          } else {
            if (!checked5) {
              setState(() {
                if (error5) {
                  error5 = !error5;
                }
                checked5 = !checked5;
                checkList[4] = controller5.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer15(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked9
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField6(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton9(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField6(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller9,
          readOnly: checked9,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error9 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton9() {
    return InkWell(
        onTap: () {
          if (controller9.text == "" || controller9.text == " ") {
            setState(() {
              if (!error9) {
                error9 = !error9;
              }
            });
          } else {
            if (!checked9) {
              setState(() {
                if (error9) {
                  error9 = !error9;
                }
                checked9 = !checked9;
                checkList[8] = controller9.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer16(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked10
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField7(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton10(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField7(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller10,
          readOnly: checked10,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: error10 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton10() {
    return InkWell(
        onTap: () {
          if (controller10.text == "" || controller10.text == " ") {
            setState(() {
              if (!error10) {
                error10 = !error10;
              }
            });
          } else {
            if (!checked10) {
              setState(() {
                if (error10) {
                  error10 = !error10;
                }
                checked10 = !checked10;
                checkList[9] = controller10.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer17(BuildContext context, String hint, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked17
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerTextField8(context, hint),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton17(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerTextField8(BuildContext context, String hint) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller17,
          readOnly: checked17,
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
              errorText: error17 ? "Please fill this field" : null,
              hintText: hint),
        ),
      ),
    );
  }

  Widget buildSubmitButton17() {
    return InkWell(
        onTap: () {
          if (controller17.text == "" || controller17.text == " ") {
            setState(() {
              if (!error17) {
                error17 = !error17;
              }
            });
          } else {
            if (!checked17) {
              setState(() {
                if (error17) {
                  error17 = !error17;
                }
                checked17 = !checked17;
                checkList[16] = controller17.text;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer2(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked6
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              buildContainerRadioField1(context, array.elementAt(0), 0),
              buildContainerRadioField1(context, array.elementAt(1), 1),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton6(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField1(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray1,
              onChanged: (val) {
                setState(() {
                  if (!checked6) {
                    groupValueForarray1 = val as int;
                    radioText1 = element;
                  }
                });
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton6() {
    return InkWell(
        onTap: () {
          if (radioText1 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked6) {
              setState(() {
                checked6 = !checked6;
                checkList[5] = radioText1;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer3(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked7
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField2(context, array.elementAt(0), 0),
              buildContainerRadioField2(context, array.elementAt(1), 1),
              buildContainerRadioField2(context, array.elementAt(2), 2),
              buildContainerRadioField2(context, array.elementAt(3), 3),
              buildContainerRadioField2(context, array.elementAt(4), 4),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton7(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField2(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray2,
              onChanged: (val) {
                if (!checked7) {
                  setState(() {
                    groupValueForarray2 = val as int;
                    radioText2 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton7() {
    return InkWell(
        onTap: () {
          if (radioText2 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked7) {
              setState(() {
                checked7 = !checked7;
                checkList[6] = radioText2;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer4(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked8
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField3(context, array.elementAt(0), 0),
              buildContainerRadioField3(context, array.elementAt(1), 1),
              buildContainerRadioField3(context, array.elementAt(2), 2),
              buildContainerRadioField3(context, array.elementAt(3), 3),
              buildContainerRadioField3(context, array.elementAt(4), 4),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton8(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField3(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray3,
              onChanged: (val) {
                if (!checked8) {
                  setState(() {
                    groupValueForarray3 = val as int;
                    radioText3 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton8() {
    return InkWell(
        onTap: () {
          if (radioText3 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked8) {
              setState(() {
                checked8 = !checked8;
                checkList[7] = radioText3;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer5(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked11
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField4(context, array.elementAt(0), 0),
              buildContainerRadioField4(context, array.elementAt(1), 1),
              buildContainerRadioField4(context, array.elementAt(2), 2),
              buildContainerRadioField4(context, array.elementAt(3), 3),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton11(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField4(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray4,
              onChanged: (val) {
                if (!checked11) {
                  setState(() {
                    groupValueForarray4 = val as int;
                    radioText4 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton11() {
    return InkWell(
        onTap: () {
          if (radioText4 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked11) {
              setState(() {
                checked11 = !checked11;
                checkList[10] = radioText4;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer6(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked12
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField5(context, array.elementAt(0), 0),
              buildContainerRadioField5(context, array.elementAt(1), 1),
              buildContainerRadioField5(context, array.elementAt(2), 2),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton12(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField5(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray5,
              onChanged: (val) {
                if (!checked12) {
                  setState(() {
                    groupValueForarray5 = val as int;
                    radioText5 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton12() {
    return InkWell(
        onTap: () {
          if (radioText5 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked12) {
              setState(() {
                checked12 = !checked12;
                checkList[11] = radioText5;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer7(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked13
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField6(context, array.elementAt(0), 0),
              buildContainerRadioField6(context, array.elementAt(1), 1),
              buildContainerRadioField6(context, array.elementAt(2), 2),
              SizedBox(
                height: 10.0,
              ),
              otlaYes ? buildOtlaTextField() : SizedBox(height: 0.0),
              otlaYes ? SizedBox(height: 10.0) : SizedBox(height: 0.0),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton13(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField6(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray6,
              onChanged: (val) {
                if (!checked13) {
                  setState(() {
                    groupValueForarray6 = val as int;
                    radioText6 = element;
                    if (radioText6 == "Yes") {
                      otlaYes = !otlaYes;
                    } else {
                      if (otlaYes) {
                        otlaYes = !otlaYes;
                      }
                    }
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildOtlaTextField() {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller13,
          readOnly: checked13,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              errorText: otlaYes
                  ? controller13.text == ""
                      ? "Please fill this field"
                      : null
                  : null,
              hintText: "Feet"),
        ),
      ),
    );
  }

  Widget buildSubmitButton13() {
    return InkWell(
        onTap: () {
          if (radioText6 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (otlaYes && controller13.text == "") {
            } else {
              if (!checked13) {
                setState(() {
                  checked13 = !checked13;
                  checkList[12] = radioText6;
                  checkList[17] = controller13.text;
                });
              }
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer8(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked14
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField7(context, array.elementAt(0), 0),
              buildContainerRadioField7(context, array.elementAt(1), 1),
              buildContainerRadioField7(context, array.elementAt(2), 2),
              buildContainerRadioField7(context, array.elementAt(3), 3),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton14(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField7(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray7,
              onChanged: (val) {
                if (!checked14) {
                  setState(() {
                    groupValueForarray7 = val as int;
                    radioText7 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton14() {
    return InkWell(
        onTap: () {
          if (radioText7 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked14) {
              setState(() {
                checked14 = !checked14;
                checkList[13] = radioText7;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer9(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked15
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField8(context, array.elementAt(0), 0),
              buildContainerRadioField8(context, array.elementAt(1), 1),
              buildContainerRadioField8(context, array.elementAt(2), 2),
              SizedBox(
                height: 10.0,
              ),
              toiletYes ? buildToiletTextField() : SizedBox(height: 0.0),
              toiletYes ? SizedBox(height: 10.0) : SizedBox(height: 0.0),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton15(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildToiletTextField() {
    return Padding(
      padding: EdgeInsets.only(left: 15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextField(
          controller: controller15,
          readOnly: checked15,
          keyboardType: TextInputType.numberWithOptions(decimal: false),
          decoration: InputDecoration(
              errorText: toiletYes
                  ? controller15.text == ""
                      ? "Please fill this field"
                      : null
                  : null,
              hintText: "No. of toilet"),
        ),
      ),
    );
  }

  Widget buildContainerRadioField8(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray8,
              onChanged: (val) {
                if (!checked15) {
                  setState(() {
                    groupValueForarray8 = val as int;
                    radioText8 = element;
                    if (radioText8 == "Yes") {
                      toiletYes = !toiletYes;
                    } else {
                      if (toiletYes) {
                        toiletYes = !toiletYes;
                      }
                    }
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton15() {
    return InkWell(
        onTap: () {
          if (radioText8 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (toiletYes && controller15.text == "") {
            } else {
              if (!checked15) {
                setState(() {
                  checked15 = !checked15;
                  checkList[14] = radioText8;
                  checkList[18] = controller15.text;
                });
              }
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  buildContainer10(BuildContext context, List<String> array, String question) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: Container(
          foregroundDecoration: !checked16
              ? null
              : BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0)),
          decoration: containerDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  question,
                  style: TextStyle(color: Colors.white, fontSize: 16.0),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              buildContainerRadioField9(context, array.elementAt(0), 0),
              buildContainerRadioField9(context, array.elementAt(1), 1),
              buildContainerRadioField9(context, array.elementAt(2), 2),
              buildContainerRadioField9(context, array.elementAt(3), 3),
              buildContainerRadioField9(context, array.elementAt(4), 4),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.38),
                child: buildSubmitButton16(),
              ),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainerRadioField9(
      BuildContext context, String element, int value) {
    return Padding(
      padding: EdgeInsets.only(left: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Radio(
              value: value,
              groupValue: groupValueForarray9,
              onChanged: (val) {
                if (!checked16) {
                  setState(() {
                    groupValueForarray9 = val as int;
                    radioText9 = element;
                  });
                }
              }),
          Padding(
            padding: const EdgeInsets.only(left: 0.0),
            child: Text(element,
                style: TextStyle(color: Colors.white, fontSize: 15.0)),
          )
        ],
      ),
    );
  }

  Widget buildSubmitButton16() {
    return InkWell(
        onTap: () {
          if (radioText9 == "") {
            var snackBar = SnackBar(
              content: Text("Please fill this field"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            if (!checked16) {
              setState(() {
                checked16 = !checked16;
                checkList[15] = radioText9;
              });
            }
          }
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }

  Widget buildCompleteSubmitButton() {
    return InkWell(
        onTap: () {
          int i;
          for (i = 0; i < 17; i++) {
            if (checkList.elementAt(i) == " ") {
              i = -1;
              break;
            }
          }
          if (i != -1) {
            Get.to(BrokerFormDetails(), arguments: ["Broker"]);
          } else {
            var snackBar = SnackBar(
              content: Text("Please fill all the fields to proceed"),
              elevation: 10.0,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        child: Container(
            width: 50.0,
            height: 50.0,
            decoration: boxDecoration(50.0),
            child: Center(
                child: Text(
              "Submit",
              style: TextStyle(color: Colors.white),
            ))));
  }
}
