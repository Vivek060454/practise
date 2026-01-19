import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/user_location_hive_model.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/login_general_model.dart';
import 'package:wellness1/model/question_model.dart';
import 'package:wellness1/model/spinners_model.dart';
import 'package:wellness1/model/sync_location_model.dart';
import 'package:wellness1/prefrences/shared_value.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/Approver/approver_home.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/drawerScreen/training_video.dart';
import 'package:wellness1/services/form1services.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);
  static String routeName = "/signInScreen";

  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool _isHidden = true, error1 = false, error2 = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var loginForm = LoginGeneral();
  var jsonString, jsonMap;
  String? responseMessage;
  var responseResult = LoginGeneral();
  var responseResultQuestion = QuestionModel();
  var jsonS, jsonM;
  var responseLocation = SyncLocation();
  bool login = false;
  bool lastActive = false;
  List<String>? list;
  bool _inProcess = false;
  bool edit = true;
  String from = "login";

  @override
  void initState() {
    super.initState();
    checkLogInStatus();
    checkFirstSeen();
  }

  checkFirstSeen() async {
    bool lastSeen = await UserPreferences.getFirstSeenStatus();
    lastActive = lastSeen;
    setState(() {});
  }

  checkLogInStatus() async {
    bool status = await UserPreferences.getLoginStatus();
    List<String> prefList = await UserPreferences.getDataList();
    setState(() {});
    login = status;
    list = prefList;
    if (login != null && login) {
      if (list?.elementAt(1) == "3") {
        Get.offAll(BrokerHome(), arguments: ['3']);
      } else if (list?.elementAt(1) == "4") {
        Get.offAll(AnalyserHome());
      } else if (list?.elementAt(1) == "5") {
        Get.offAll(VerifierHome());
      } else if (list?.elementAt(1) == "9") {
        Get.offAll(ApproverHome());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topRight, colors: [
          Color(0xff17A149),
          Color(0xFFC3C7B8),
        ])),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 50,
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    height: 10.0,
                  ),
                  FadeAnimation(
                      1,
                      Center(
                          child: Image.asset(
                        'assets/wellness_icon.png',
                        height: 120,
                      ))
                      /*Text(
                        "Login",
                        style: TextStyle(
                          shadows: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.7),
                                blurRadius: 10.0,
                                spreadRadius: 2.0)
                          ],
                          color: Colors.white,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w800,
                          fontSize: 40.0,
                        ),
                      )*/
                      ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(60), topRight: Radius.circular(60))),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Column(
                      children: <Widget>[
                        Center(
                          child: Container(
                            child: FadeAnimation(
                                1.5,
                                Text(
                                  "Login",
                                  style: TextStyle(
                                    color: Color(0xff333333),
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w800,
                                    fontSize: 32.0,
                                  ),
                                )),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        FadeAnimation(
                            1.4,
                            Container(
                              decoration: BoxDecoration(
                                  color: Colors.white, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: Color.fromRGBO(32, 132, 232, .3), blurRadius: 20, offset: Offset(0, 10))]),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey[200]??Colors.grey))),
                                    child: buildTextField("Email", emailController),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey[200]??Colors.grey))),
                                    child: buildTextField("Password", passwordController),
                                  ),
                                ],
                              ),
                            )),
                        SizedBox(
                          height: 40,
                        ),
                        FadeAnimation(
                          1.6,
                          ElevatedButton(
                            style: ButtonStyle(backgroundColor: MaterialStateColor.resolveWith((states) => Colors.white), elevation: MaterialStateProperty.resolveWith((states) => 0)),
                            onPressed: () {
                              setState(() {
                                if (emailController.text == "") {
                                  error1 = true;
                                } else {
                                  error1 = false;
                                }
                                if (passwordController.text == "") {
                                  error2 = true;
                                } else {
                                  error2 = false;
                                }
                                if (emailController.text != "" && passwordController.text != "") {
                                  edit = false;
                                  validateDetails();
                                }
                              });
                            },
                            child: Container(
                              height: 50,
                              margin: EdgeInsets.symmetric(horizontal: 50),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Color(0xff43A047)),
                              child: Center(
                                child: (_inProcess)
                                    ? Container(
                                        width: 50.0,
                                        height: 50.0,
                                        color: Colors.transparent,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                            backgroundColor: Colors.black12,
                                          ),
                                        ),
                                      )
                                    : Text(
                                        "Login",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                      ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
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

  Widget buildTextField(String hint, TextEditingController controller) {
    return TextField(
      readOnly: !edit,
      keyboardType: hint == 'Email' ? TextInputType.emailAddress : TextInputType.visiblePassword,
      controller: controller,
      style: TextStyle(
        shadows: [BoxShadow(color: Colors.white24.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
        color: Colors.black,
        fontFamily: "Sofia",
        fontSize: 18.0,
      ),
      obscureText: hint == 'Email' ? false : _isHidden,
      decoration: InputDecoration(
        border: InputBorder.none,
        errorText: controller == passwordController
            ? error2
                ? "Please fill this field"
                : null
            : error1
                ? "Please fill this field"
                : null,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey, fontFamily: "Sofia"),
        suffixIcon: InkWell(
            onTap: () {
              setState(() {
                _isHidden ? _isHidden = false : _isHidden = true;
              });
            },
            child: Icon(
              hint == 'Password' ? (_isHidden ? Icons.visibility_off : Icons.visibility) : null,
              size: 25.0,
            )),
      ),
    );
  }

  validateDetails() async {
    this.setState(() {
      _inProcess = true;
    });
    var response = await FormServices.getLoginGeneral(emailController.text, passwordController.text);
    print('login response : ${response?.body}');
    if (response?.statusCode == 200) {
      jsonString = response?.body;
      jsonMap = json.decode(jsonString);
      responseMessage = jsonMap['msg'];
    }

    // Timer(Duration(seconds: 20), (){
    //   responseMessage = null;
    // });

    if (responseMessage == null) {
      var snackBar = SnackBar(
        duration: Duration(
          seconds: 1,
        ),
        content: Text("Network Error, Please try after some time!"),
      );
      this.setState(() {
        edit = true;
        _inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (responseMessage == "SUCCESS") {
      responseResult = LoginGeneral.fromJson(jsonMap);
      fillDetails(responseResult);
    } else if (responseMessage == "Email Mismatch") {
      var snackBar = SnackBar(
        duration: Duration(
          seconds: 2,
        ),
        content: Text("Please check email or password"),
      );
      this.setState(() {
        edit = true;
        _inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (responseMessage == "Incorrect Password") {
      var snackBar = SnackBar(
        duration: Duration(
          seconds: 2,
        ),
        content: Text("Password does not match"),
      );
      this.setState(() {
        edit = true;
        _inProcess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Widget buildContainer(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        //height: MediaQuery.of(context).size.height * 0.3,
        child: Container(
          decoration: BoxDecoration(
              // image: DecorationImage(
              //     image: AssetImage('assets/background10.png'),
              //     fit: BoxFit.cover),
              color: Colors.red,
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 20.0,
              ),
              buildTextField("Email", emailController),
              SizedBox(
                height: 20.0,
              ),
              buildTextField("Password", passwordController),
              SizedBox(
                height: 20.0,
              ),
              buildSubmitButton(),
              SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  fillDetails(LoginGeneral responseResult) async {
    List<LocationSpinner> spinner = [];
    spinner = responseResult.locationData??[];
    final userLocationBox = Boxes.getUserLocation();
    await userLocationBox.clear();
    for (int i = 0; i < spinner.length; i++) {
      final location = UserLocationHiveModel(
          rId: spinner[i].rId,
          rName: spinner[i].rName,
          srId: spinner[i].srId,
          srName: spinner[i].srName,
          pcId: spinner[i].pcId,
          fromLocation: spinner[i].fromLocation,
          toLocation: spinner[i].toLocation);
      userLocationBox.add(location);
    }
    sendUserToParticularScreen();
  }

  sendUserToParticularScreen() async {
    responseResult = LoginGeneral.fromJson(jsonMap);
    userId.$ = responseResult.userData?.uId??'';
    userType.$ = responseResult.userData?.uType??"";
    userName.$ = responseResult.userData?.uName??"";
    userEmail.$ = responseResult.userData?.uEmail??"";
    userPassword.$ = passwordController.text;
    logInStatus.$ = true;
    await UserPreferences.setLoginStatus(true);
    await UserPreferences.setDataList(responseResult.userData?.uId??"", responseResult.userData?.uType??"", responseResult.userData?.uName??"", responseResult.userData?.uEmail??"", passwordController.text);
    if (responseResult.userData?.uType == "3") {
      storeDetails(responseResult.userData?.uId??"", responseResult.userData?.uType??'', "", "1", "");
    } else if (responseResult.userData?.uType == "4") {
      storeDetails(responseResult.userData?.uId??"", responseResult.userData?.uType??"", "", "1", "");
    } else if (responseResult.userData?.uType == "5") {
      storeDetails(responseResult.userData?.uId??"", responseResult.userData?.uType??"", "", "1", "");
    } else if (responseResult.userData?.uType == "9") {
      storeDetails(responseResult.userData?.uId??"", responseResult.userData?.uType??"", "", "1", "");
    } else {
      var snackBar = SnackBar(
        duration: Duration(
          seconds: 2,
        ),
        content: Text("To be implemented further"),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      setState(() {
        edit = true;
        _inProcess = false;
      });
    }
  }

  storeDetails(String id, String type, String sync, String login, String survey) async {
    responseMessage = jsonMap['msg'];
    if (responseMessage == "SUCCESS") {
      //responseLocation = SyncLocation.fromJson(jsonMap);
      this.setState(() {
        _inProcess = false;
      });

      if (!_inProcess) {
        if (type == "3") {
          if (lastActive == true) {
            Get.offAll(BrokerHome(), arguments: [type]);
          } else {
            Get.offAll(TrainingVideoScreen(), arguments: [from, type]);
          }
        } else if (type == "4") {
          if (lastActive == true) {
            Get.offAll(AnalyserHome());
          } else {
            Get.offAll(TrainingVideoScreen(), arguments: [from, type]);
          }
        } else if (type == "5") {
          if (lastActive == true) {
            Get.offAll(VerifierHome());
          } else {
            Get.offAll(TrainingVideoScreen(), arguments: [from, type]);
          }
        } else if (type == "9") {
          if (lastActive == true) {
            print(id);
            Get.offAll(ApproverHome());
          } else {
            Get.offAll(TrainingVideoScreen(), arguments: [from, type]);
          }
        }
      }
    } else {
      setState(() {
        edit = true;
      });
    }
  }
}
