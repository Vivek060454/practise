import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Hive/HiveDao/location_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_form1_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_status_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/user_details_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/screens/broker/brokerDataDetails/imageFullScreen.dart';
import 'package:wellness1/services/form1services.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({Key ?key}) : super(key: key);
  @override
  ImageShow createState() => ImageShow();
}

class ImageShow extends State<ImageScreen> {
  String id = Get.arguments[0]??"";
  String comeFromMain = Get.arguments[1]??"";
  List<LocationDetailsHiveModel> locationDetailsModelList = [];
  LocationDetailsHiveDao? locationDetailsDao;
  LocationStatusHiveDao? locationStatusDao;
  UserDetailsHiveDao? userDetailsDao;
  LocationForm1HiveDao? form1responseDao;
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<UserDetailsHiveModel> userDetailsModelList = [];
  List<UserDetailsHiveModel> userCallingModelList = [];
  List<LocationForm1HiveModel> locationForm1ResponseModelList = [];
  var jsonPhotoString;
  var jsonPhotoMap;
  bool loading=false;
  var jsonString, jsonMap;
  bool result =  false;
  @override
  void initState() {
    locationDetailsDao =LocationDetailsHiveDao();
    locationStatusDao =LocationStatusHiveDao();
    userDetailsDao =UserDetailsHiveDao();
    form1responseDao = LocationForm1HiveDao();
    loading = true;
    fetchDetails();
    super.initState();
  }

  Future<bool> _onBackPressed() async {
    Get.back(result: result);
    return true; // Or return false if needed
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        appBar: AppBar(

            backgroundColor:  Color(0xff4CAF50),
            title: Text(
              'Images',
            )),
        body: loading
            ? Center(
                child: CircularProgressIndicator(
                strokeWidth: 2,
              ))
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: jsonPhotoMap.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.618),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        child: card(context, index),
                        onTap: () async{
                           result = await
                          Get.to(
                              FullScreen(), arguments: [id,jsonPhotoMap[index]['imageName'],
                            jsonPhotoMap[index]['imageType'],comeFromMain]);
                          if(result){
                            fetchDetails();
                          }
                          // fetchDetails();
                        });
                  },
                ),
              ),
      ),
    );
  }

  void fetchDetails() async {
    var details = locationDetailsDao?.getSelectedLocationDetail(id);
    var status = locationStatusDao?.getSelectedLocationStatus(id);
    locationDetailsModelList = details ??[];
    locationStatusModelList = status ?? [];
    var form1Response = form1responseDao?.getSelectedForm1Response(
        id, locationStatusModelList[0].lCreatedBy??"");
    locationForm1ResponseModelList = form1Response??[];
    var userDetails = userDetailsDao?.getUserDetailsById(locationStatusModelList[0].lCreatedBy??"");
    userDetailsModelList = userDetails ??[];
    var response = await FormServices.getSurveyAnswers("3", id);
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
    }
    locationDetailsModelList = details ??[];
    jsonPhotoString = locationDetailsModelList[0].lPhoto;
    jsonPhotoMap = json.decode(jsonPhotoString);
    loading = false;
    setState(() {});
  }

  card(BuildContext context, int index) {
    var jsonPhotoString = locationDetailsModelList[0].lPhoto;
    var jsonPhotoMap = json.decode(jsonPhotoString??"");
    return Card(
      shape: RoundedRectangleBorder(
        side: new BorderSide(color: Colors.grey, width: 1.0),
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 0.0,
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
                width: double.infinity,
                height: 200,
                child: ClipRRect(
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16), bottom: Radius.zero),
                  child: Image.network(
                    baseUrl + imagePrefix + jsonPhotoMap[index]['imageName'],
                    fit: BoxFit.fill,
                  ),
                )),
            // Expanded(
            //   child:
            Center(
              child: Container(
                padding: EdgeInsets.all(10),
                child: Text(
                  "${jsonPhotoMap[index]['imageType']}",
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
            // ),
          ]),
    );
  }
}
