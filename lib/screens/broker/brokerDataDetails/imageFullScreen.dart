import 'dart:convert';
import 'dart:io';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/HiveDao/analyser_survey_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/broker_survey_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/location_status_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/schedule_meeting_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/user_location_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/analyser_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/broker_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form2_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/schedule_meeting_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/verifier_response_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:photo_view/photo_view.dart';
import 'package:wellness1/model/image_model.dart';
import 'package:wellness1/model/survey_stats_model.dart';
import 'package:wellness1/model/sync_location_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/services/form1services.dart';

class FullScreen extends StatefulWidget {
  const FullScreen({Key? key}) : super(key: key);

  @override
  _FulScreen createState() => _FulScreen();
}

class _FulScreen extends State<FullScreen> {
  int currentPage = 0;
  String id = Get.arguments[0]??"";
  String imageName = Get.arguments[1]??"";
  String imageType = Get.arguments[2]??"";
  String comeFromMain = Get.arguments[3]??"";
  List<LocationDetailsHiveModel> locationDetailsModelList = [];
  LocationDetailsHiveDao? locationDetailsHiveDao;
  PageController pageController = PageController();
  bool loading=false;
  var jsonPhotoString;
  var jsonPhotoMap;
  File? imageFile;
  File? imageFileUpload;
  List<String> imageFilePath = [];
  List<File?> imageFileList = List.filled(6, null);

  List<String> imageContent = [];
  List<ImageModel> imageModelList = [];
  List<String> lists = [];

  LocationStatusHiveDao? locationStatusDao;
  BrokerSurveyDetailsHiveDao? brokerSurveyDao;
  AnalyserSurveyDetailsHiveDao? analyserSurveyDao;
  UserLocationHiveDao? userLocationsDao;
  ScheduleMeetingHiveDao? scheduleMeetingDao;
  List<LocationStatusHiveModel> allLocationStatusModelList = [];

  @override
  void initState() {
    locationStatusDao = LocationStatusHiveDao();
    brokerSurveyDao = BrokerSurveyDetailsHiveDao();
    analyserSurveyDao = AnalyserSurveyDetailsHiveDao();
    userLocationsDao = UserLocationHiveDao();
    scheduleMeetingDao = ScheduleMeetingHiveDao();
    locationDetailsHiveDao =LocationDetailsHiveDao();
    loading = true;
    fetchDetails();
    pageController = new PageController(
      initialPage: currentPage,
    );
    setState(() {});
    super.initState();
  }

  @override
  dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        title: Text(
          'Images',
        ),
        actions: [
          comeFromMain == "Analyser"
              ? IconButton(
                  onPressed: () {
                    // pickImageFromCamera();
                    dialogPopUp();
                  },
                  icon: Icon(
                    Icons.camera_enhance_outlined,
                    color: Colors.white,
                    size: 30,
                  ))
              : Container()
        ],
      ),
      body: loading
          ? Center(
              child: CircularProgressIndicator(
              strokeWidth: 2,
            ))
          : builder(context),
    );
  }

  void fetchDetails() async {
    var details = locationDetailsHiveDao?.getSelectedLocationDetail(id);
    locationDetailsModelList = details??[];
    print(locationDetailsModelList[0].lPhoto);
    jsonPhotoString = locationDetailsModelList[0].lPhoto;
    jsonPhotoMap = json.decode(jsonPhotoString);
    loading = false;
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;

    setState(() {});
  }

  builder(BuildContext context) {
    ImageProvider<Object>? imageProvider;

    if (imageFileUpload != null) {
      imageProvider = FileImage(File(imageFileUpload?.path??"")) as ImageProvider<Object>?;
    } else {
      imageProvider = NetworkImage(baseUrl + imagePrefix + imageName);
    }

    return Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            height: 100,
          ),
          Container(
              height: 500,
              width: 300,
              child:PhotoView(
                imageProvider: imageProvider,
              )),
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Text(
                    imageType,
                    // "${jsonPhotoMap[index]['imageType']}",
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
          ),
        ]);
  }

  Future<String> fetchPath() async {
    // String path = await ExtStorage.getExternalStoragePublicDirectory(
    //     ExtStorage.DIRECTORY_PICTURES);
    Directory? path =  await getExternalStorageDirectory();
    return path?.path ??"";
  }


  void dialogPopUp() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Choose..",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              ListTile(
                title: Text(
                  "Camera",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  pickImageFromCamera();
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(
                  "Gallery",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  pickImageFromGallery();
                  Navigator.pop(context);
                },
              ),
            ],
          );
        });
  }

  Future pickImageFromCamera() async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 50);

    String path = await fetchPath();

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        imageFile = file;
        _cropImage(imageFile!, path);
      });
    }
  }

  void pickImageFromGallery() async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);
    String path = await fetchPath();

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        imageFile = file;
        if (imageFile != null) {
          _cropImage(imageFile!, path);
        }

      });
    }
  }
  ImageCropper _imageCropper = new ImageCropper();

  Future<void> _cropImage(File file, String path) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: file.path,
      maxWidth: 1080, // Optional: Limit resolution
      maxHeight: 1080, // Optional: Limit resolution
      aspectRatio: defaultTargetPlatform == TargetPlatform.iOS
          ? CropAspectRatio(ratioX: 1, ratioY: 1) // ✅ Required for iOS
          : null,
      compressFormat: ImageCompressFormat.jpg, // ✅ Latest parameter format
      compressQuality: 90, // Adjust quality
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          toolbarColor: Color(0xff4CAF50),
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Cropper',
        ),
      ],
    );

    if (croppedFile != null) {
      File finalFile = File(croppedFile.path);
      setState(() {
        imageFile = finalFile;
        replaceImageDialog(context);
        print(finalFile);
      });
    }
  }


  replaceImageDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            backgroundColor: Colors.white,
            title: Text(
              'Want to Replace this image?',
              style: TextStyle(
                  fontSize: 20,
                  foreground: Paint()
                    ..shader = LinearGradient(
                      colors: [Colors.yellow, Colors.deepPurple],
                      begin: Alignment.centerLeft,
                      end: Alignment.bottomRight,
                    ).createShader(Rect.fromLTWH(0.0, 0.0, 320.0, 80.0))),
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
                    setState(() {
                      Get.back();
                      imageFileUpload = imageFile;
                      sendDataToServer(
                          lists[0], id, imageFileUpload!, imageType);
                    });
                  })
            ],
          );
        });
  }

  void sendDataToServer(String userId, String lId, File newImage,
      String newImageType) async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Replacing Image'
    );
    var response = await FormServices.replaceImageAnalyser(
        userId, lId, newImage, newImageType);
    print(response?.body);
    var jsonString = response?.body;
    var jsonMap = jsonDecode(jsonString??"");
    print(jsonMap);
    var msg = jsonMap['msg'];
    if (response?.statusCode == 200) {
      Get.back();
      syncAllLocation();
      var snackBar = SnackBar(
        content: Text(msg),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back();
    }
  }

  void syncAllLocation() async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Updating Data'
    );
    List<SurveyStats> surveyStats = [];
    for (int i = 0; i < allLocationStatusModelList.length; i++) {
      var broker = brokerSurveyDao?.getSelectedSurveyDetail(allLocationStatusModelList[i].lId??"0");
      var analyser = analyserSurveyDao?.getSelectedSurveyDetail(allLocationStatusModelList[i].lId??")");

      SurveyStats survey = SurveyStats(locationId: allLocationStatusModelList[i].lId??"",brokerSurvey: (broker?.length??0)>0?true:false,
      analyserSurvey: (analyser?.length ??0)>0?true:false
      );

      // survey.locationId = allLocationStatusModelList[i].lId??"";
      //  if (broker.length > 0) {
      //   survey.brokerSurvey = true;
      // } else {
      //   survey.brokerSurvey = false;
      // }
      //  if (analyser.length > 0) {
      //   survey.analyserSurvey = true;
      // } else {
      //   survey.analyserSurvey = false;
      // }
      surveyStats.add(survey);
    }
    var response =
        await FormServices.getAllLocation(lists[0], lists[1], "", "1", "");
    storeData(response);
  }

  storeData(var response) async {
    print('Storing data');

    final locationStatusBox = Boxes.getLocationStatus();
    final locationDetailBox = Boxes.getLocationDetails();
    final scheduleMeetingBox = Boxes.getScheduleMeeting();
    final userDetailBox = Boxes.getDetails();
    final locationForm1Box = Boxes.getForm1();
    final locationForm2Box = Boxes.getLocationForm2();
    final verifierResponseBox = Boxes.getVerifierResponse();
    final brokerSurveyBox = Boxes.getBrokerSurveyDetails();
    final analyserSurveyBox = Boxes.getAnalyserSurveyDetails();

    await locationStatusBox.clear();
    await locationDetailBox.clear();
    await scheduleMeetingBox.clear();
    await userDetailBox.clear();
    await locationForm1Box.clear();
    await locationForm2Box.clear();
    await verifierResponseBox.clear();
    await brokerSurveyBox.clear();
    await analyserSurveyBox.clear();

    var jsonString, jsonMap;
    var responseMessage, responseLocation;
    if (response.statusCode == 200) {
      jsonString = response.body;
      jsonMap = json.decode(jsonString);
    }
    responseMessage = jsonMap['msg'];
    if (responseMessage == "SUCCESS") {
      responseLocation = SyncLocation.fromJson(jsonMap);

      for (int i = 0; i < responseLocation.locationMaster.length; i++) {
        final newLocation = LocationStatusHiveModel.fromJson(responseLocation.locationMaster[i]);
        locationStatusBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationDetails.length; i++) {
        final newLocation = LocationDetailsHiveModel.fromJson(responseLocation.locationDetails[i]);
        locationDetailBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.scheduleMeeting.length; i++){
        final newLocation = ScheduleMeetingHiveModel.fromJson(responseLocation.scheduleMeeting[i]);
        scheduleMeetingBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.allUsers.length; i++) {
        final userDetails = responseLocation.allUsers[i].toJson();
        final newLocation = UserDetailsHiveModel.fromJson(userDetails);
        userDetailBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationForm1Response.length; i++) {
        final locationForm1 = responseLocation.locationForm1Response[i].toJson();
        final newLocation = LocationForm1HiveModel.fromJson(locationForm1);
        locationForm1Box.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationForm2Response.length; i++) {
        final locationForm2 = responseLocation.locationForm2Response[i].toJson();
        final newLocation = LocationForm2HiveModel.fromJson(locationForm2);
        locationForm2Box.add(newLocation);
      }

      for (int i = 0; i < responseLocation.verifierResponse.length; i++) {
        final newLocation = VerifierResponseHiveModel.fromJson(responseLocation.verifierResponse[i]);
        verifierResponseBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.brokerSurvey.length; i++) {
        final brokerSurvey = responseLocation.brokerSurvey[i].toJson();
        final newLocation = BrokerSurveyDetailsHiveModel.fromJson(brokerSurvey);
        brokerSurveyBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.analyserSurvey.length; i++) {
        final analyserSurvey = responseLocation.analyserSurvey[i].toJson();
        final newLocation = AnalyserSurveyDetailsHiveModel.fromJson(analyserSurvey);
        analyserSurveyBox.add(newLocation);
      }
    }
    print('data stored');
    Get.back();
    Get.back(result: true);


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
                                'Updating Data',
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

  buildDialogSend(BuildContext context) {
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
                      Center(
                        child: CircularProgressIndicator(
                          color: Colors.black,
                          strokeWidth: 4,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Flexible(
                              child: Text(
                                'Image Replacing',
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
}
