import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/screens/Approver/approver_home.dart';
import 'package:wellness1/services/form1services.dart';
import '../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../Hive/HiveDao/schedule_meeting_hive_dao.dart';
import '../../Hive/hiveModel/schedule_meeting_hive_model.dart';

class ApproverOpenLocationScreen extends StatefulWidget {
  const ApproverOpenLocationScreen({super.key});


  @override
  _ApproverOpenLocationScreenState createState() => _ApproverOpenLocationScreenState();
}

class _ApproverOpenLocationScreenState extends State<ApproverOpenLocationScreen> {
  String lId = Get.arguments[0]??"";
  String userId = Get.arguments[1]??"";

  Map<String, bool> approvedValues = {
    'Good business expected': false,
    'Higher income group people are living': false,
    'The size of shop is good for future prospective': false,
    'Rent budget is good': false,
    'Good Foot fall in front of the shop': false,
  };
  Map<String, bool> rejectedValues = {
    'Higher rental': false,
    'Catchment not good': false,
    'Doctors availability low': false,
    'Low Footfall': false,
    'Size of shop is not very less': false,
  };

  var tmpArray = [];
  var rejArray = [];
  TextEditingController controller = TextEditingController();
  TextEditingController remarkController = TextEditingController();

  bool uncheck = false;
  int app = 0;
  int rej = 0;
  int maybe = 0;

  LocationStatusHiveDao? locationStatusHiveDao;
  ScheduleMeetingHiveDao? scheduleMeetingHiveDao;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff4CAF50),
          title: Text("WF LEAD APP",style: TextStyle(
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
          ),),
          bottom: TabBar(
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/approvelocation.png',width: 20,),
                    Text('Approved',style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: Colors.white,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w800,
                      fontSize: 15.0,
                    ),)
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Image.asset('assets/rejectedlocation.png',width: 25,),
                  Text('Rejected',style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w800,
                    fontSize: 15.0,
                  ),)
                ],
              ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/maybe1.png',width: 25,),
                    Text('May Be',style: TextStyle(
                      shadows: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.7),
                            blurRadius: 10.0,
                            spreadRadius: 2.0)
                      ],
                      color: Colors.white,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w800,
                      fontSize: 15.0,
                    ),)
                  ],
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(

          physics: NeverScrollableScrollPhysics(),
          children: [
            Center(
              child: buildApprovedChecklist(),
            ),
            Center(
              child: buildRejectedChecklist(),
            ),
            Center(
              child: buildMaybe(),
            ),
          ],
        ),
      ),
    );
  }

  buildApprovedChecklist(){
   return Column(
     children: [
       Expanded(
         child: ListView(
           children: approvedValues.keys.map((String key) {
             return FadeAnimation(
               0.2, Container(
                 margin: EdgeInsets.only(left: 10,right: 10,top: 8),
                 decoration: BoxDecoration(
                     boxShadow: [
                       BoxShadow(
                           color: Colors.grey.withValues(alpha: 0.6),
                           blurRadius: 10.0,
                           spreadRadius: 4.0)
                     ],
                     color: Colors.white,
                     borderRadius: BorderRadius.all(Radius.circular(15.0))),
                 child: CheckboxListTile(
                   title: Text(key),
                   value: approvedValues[key],
                   onChanged: (bool? value) {
                     setState(() {
                       approvedValues[key] = value??false;
                       if(value == true)
                       {
                         tmpArray.add(key);
                         app = tmpArray.length;

                       }else{
                         tmpArray.removeWhere((key) => approvedValues[key] == false);

                       }
                     });
                     // print(key);
                   },
                 ),
               ),
             );
           }).toList(),

         ),
       ),
       GestureDetector(
         onTap: (){
           // getCheckboxItems();
           if(tmpArray.isEmpty){
             // print(tmpArray);
             redSnack('Select At least One');
           }else{
             // print(tmpArray);
             buildAppRemarkDialog(context);}
         },
         child: Container(
           width: 50.0,
           height: 50.0,
           margin: EdgeInsets.all(20),
           decoration: boxDecoration(50.0),
           child: Icon(Icons.check),
         ),
       )

     ],
   );}

  buildRejectedChecklist(){
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: rejectedValues.keys.map((String key) {
              return FadeAnimation(
                0.3, Container(
                  margin: EdgeInsets.only(left: 10,right: 10,top: 8),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.6),
                            blurRadius: 10.0,
                            spreadRadius: 4.0)
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15.0))),
                  child: CheckboxListTile(

                    title: Text(key),
                    value: rejectedValues[key],
                    onChanged: (bool? value) {
                      setState(() {
                        rejectedValues[key] = value ??false;
                        if(value == true)
                        {
                          rejArray.add(key);
                          rej =rejArray.length;
                        }else{
                          rejArray.removeWhere((key) => rejectedValues[key] == false);
                        }

                      });
                      // print(key);
                    },
                  ),
                ),
              );
            }).toList(),

          ),
        ),
        GestureDetector(
          onTap: (){
            if(rejArray.isEmpty){
              redSnack('Select At least One');
            }else{
              // print("rejected" + rejArray.toString());
              buildRejRemarkDialog(context);
            }


          },
          child: Container(
            width: 50.0,
            height: 50.0,
            margin: EdgeInsets.all(20),
            decoration: boxDecoration(50.0),
            child: Icon(Icons.check),
          ),
        )

      ],
    );
  }

  buildMaybe(){
    return
      Column(
        children: [
        Container(
          height: 150,
          margin: EdgeInsets.only(top: 200,left: 15,right: 15,bottom: 200),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: Colors.grey..withValues(alpha: 0.6),
                    blurRadius: 10.0,
                    spreadRadius: 4.0)
              ],
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: Column(
            children: [
              Text("Enter a Reason for may be ?",style: TextStyle(
                shadows: [
                  BoxShadow(
                      color: Colors.white10.withValues(alpha: 0.4),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ],
                color: Colors.green,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 16.0,
              ),),
              SizedBox(height: 10,),
              TextField(
                controller: controller,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1,color: Color(0x451C1A1A)),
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
                  hintText:  'Reason?',
                  labelText:  'Reason',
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
                  ) ,
                  hintStyle:  TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white..withValues(alpha: 0.7),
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
            ],
          ),
        ),

          GestureDetector(
            onTap: (){
              if(controller.text.isEmpty){
                redSnack('Enter Reason');
              }else {
                buildMaybeRemarkDialog(context);
              }
            },
            child: Container(
              width: 50.0,
              height: 50.0,
              margin: EdgeInsets.all(20),
              decoration: boxDecoration(50.0),
              child: Icon(Icons.check),
            ),
          )
      ],);


      }

  buildAppRemarkDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: SizedBox(
            width: 160,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              color: Colors.white,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Wrap(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(20),
                    width: double.infinity,
                    color: Colors.lightGreen,
                    child: Column(
                      children: <Widget>[
                        Container(height: 10),
                        Row(
                          children: <Widget>[
                            Container(width: 15),
                            Text(
                              "Remark",
                              style: TextStyle(
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 21.0,
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Icon(
                              Icons.report,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(25),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Container(
                          height: 100.0,
                          color: Colors.black12.withValues(alpha: 0.05),
                          padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                          child: TextField(
                            controller: remarkController,
                            maxLines: 3,
                            style:
                            TextStyle(color: Colors.grey[600], fontSize: 18),
                            keyboardType: TextInputType.multiline,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText:
                              'Remark here',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Sofia",
                                  color: Colors.black38),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent
                              ),
                              onPressed: () {
                                Get.back();
                              },
                              child: Text("CLOSE", style: TextStyle(color: Colors.pink[500])),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent
                              ),
                              onPressed: () {
                                if(remarkController.text.isEmpty){
                                  redSnack('Enter Remark');
                                }else{
                                  // Get.back();
                                  locationStageChange("1", "1",  jsonEncode(tmpArray), tmpArray.length.toString(), "NF", "0", "NF", "0", remarkController.text);
                                }
                              },
                              child: Text("SUBMIT",
                                  style: TextStyle(
                                      color: Colors.black)
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  buildRejRemarkDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: SizedBox(
            width: 160,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              color: Colors.white,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Wrap(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(20),
                    width: double.infinity,
                    color: Colors.lightGreen,
                    child: Column(
                      children: <Widget>[
                        Container(height: 10),
                        Row(
                          children: <Widget>[
                            Container(width: 15),
                            Text(
                              "Remark",
                              style: TextStyle(
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 21.0,
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Icon(
                              Icons.report,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(25),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Container(
                          height: 100.0,
                          color: Colors.black12.withValues(alpha: 0.05),
                          padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                          child: TextField(
                            controller: remarkController,
                            maxLines: 3,
                            style:
                            TextStyle(color: Colors.grey[600], fontSize: 18),
                            keyboardType: TextInputType.multiline,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText:
                              'Remark here',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Sofia",
                                  color: Colors.black38),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                              ),
                              onPressed: () {
                                Get.back();
                              },
                              child: Text("CLOSE", style: TextStyle(color: Colors.pink[500]),),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent
                              ),
                              onPressed: () {
                                if(remarkController.text.isEmpty){
                                  redSnack('Enter Remark');
                                }else{
                                  Get.back();
                                  locationStageChange("1", "2",  "NF", "0", jsonEncode(rejArray.toString()), rejArray.length.toString(), "NF", "0", remarkController.text);

                                }
                              },
                              child: Text("SUBMIT",
                                  style: TextStyle(color: Colors.black)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  buildMaybeRemarkDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: SizedBox(
            width: 160,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              color: Colors.white,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Wrap(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(20),
                    width: double.infinity,
                    color: Colors.lightGreen,
                    child: Column(
                      children: <Widget>[
                        Container(height: 10),
                        Row(
                          children: <Widget>[
                            Container(width: 15),
                            Text(
                              "Remark",
                              style: TextStyle(
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 21.0,
                                  color: Colors.white),
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Icon(
                              Icons.report,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(25),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Container(
                          height: 100.0,
                          color: Colors.black12.withValues(alpha: 0.05),
                          padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                          child: TextField(
                            controller: remarkController,
                            maxLines: 3,
                            style:
                            TextStyle(color: Colors.grey[600], fontSize: 18),
                            keyboardType: TextInputType.multiline,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText:
                              'Remark here',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Sofia",
                                  color: Colors.black38),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent
                              ),
                              onPressed: () {
                                Get.back();
                              },
                              child: Text("CLOSE", style: TextStyle(color: Colors.pink[500]),),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent
                              ),
                              onPressed: () {
                                if(remarkController.text.isEmpty){
                                  redSnack('Enter Remark');
                                }else{
                                  Get.back();
                                  locationStageChange("1", "3",  "NF", "0", "NF", "0", controller.text.trim(), "0", remarkController.text);
                                }
                              },
                              child: Text("SUBMIT",
                                  style: TextStyle(color: Colors.black)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void locationStageChange(String action, String hotColdMay, String hotReason, String hotScore, String coldReason,
      String coldScore, String mayBeReason, String mayBeScore, String remark) async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Sending Data'
    );
    var response = await FormServices.sendVerifierResponse(
        lId,userId,action,hotColdMay,hotReason,hotScore,coldReason,
        coldScore,mayBeReason,mayBeScore,remark,"");
    if (response.statusCode == 200) {
      var jsonString = response.body;
      var jsonMap = json.decode(jsonString);
      var responseData = jsonMap['data'];
      var responseSchedule = responseData[0]['schedule_meeting'];
      final scheduleMeetingBox = Boxes.getScheduleMeeting();
      if (!(responseSchedule.length > 0) && responseSchedule != null) {
        for (int i = 0; i < responseSchedule.length; i++) {
          final newLocation = ScheduleMeetingHiveModel.fromJson(responseSchedule.scheduleMeeting[i]);
          scheduleMeetingBox.add(newLocation);
        }
      }
      Get.offAll(ApproverHome());
    }else{
      redSnack("Something Went wrong");
      Get.back();
    }
  }

}
