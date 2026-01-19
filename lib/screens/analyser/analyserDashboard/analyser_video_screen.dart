import 'dart:convert';
import 'dart:io';
import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_player/video_player.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/HiveDao/analyser_survey_details_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/broker_survey_details_hive_dao.dart';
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
import 'package:wellness1/model/survey_stats_model.dart';
import 'package:wellness1/model/sync_location_model.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/analyser/analyserDashboard/video_compress.dart';
import 'package:wellness1/services/form1services.dart';

class AnalyserVideoScreen extends StatefulWidget {
  const AnalyserVideoScreen({super.key});

  @override
  _AnalyserVideoScreenState createState() => _AnalyserVideoScreenState();
}

class _AnalyserVideoScreenState extends State<AnalyserVideoScreen> {
  File? vFile;
  List<File> compFile = [];
  VideoPlayerController? videoPlayerController;
  List<VideoPlayerController> videoPlayerControllerList = [];
  Future<void>? videoPlayerFuture;
  String id = Get.arguments[0]??"";
  String userId = Get.arguments[1]??"";
  List<String> lists = [];
  LocationStatusHiveDao? locationStatusDao;
  BrokerSurveyDetailsHiveDao? brokerSurveyDao;
  AnalyserSurveyDetailsHiveDao? analyserSurveyDao;
  UserLocationHiveDao? userLocationsDao;
  ScheduleMeetingHiveDao? scheduleMeetingDao;
  List<LocationStatusHiveModel> allLocationStatusModelList = [];
  MediaInfo? compressInfo;
  int? videoSize;

  @override
  void initState() {
    super.initState();
    // print(id);
    // print(userId);
    locationStatusDao = LocationStatusHiveDao();
    brokerSurveyDao = BrokerSurveyDetailsHiveDao();
    analyserSurveyDao = AnalyserSurveyDetailsHiveDao();
    userLocationsDao = UserLocationHiveDao();
    scheduleMeetingDao = ScheduleMeetingHiveDao();
    fetchLocation();
  }

  @override
  void dispose() {
    for (int i = 0; i < videoPlayerControllerList.length; i++) {
      videoPlayerControllerList[i].dispose();
    }
    // videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        title: Text(
          "Video Upload",
          style: TextStyle(
            /* shadows: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],*/
            color: Colors.white,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 18.0,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: TextButton(
                child: Container(
                  margin: EdgeInsets.all(10),
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.all(Radius.circular(6.0)),
                  ),
                  child: Center(
                      child: Text(
                    compFile.isEmpty ? 'Add Video' : 'Add More Video',
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  )),
                ),
                onPressed: () {
                  if (compFile.length < 4) {
                    dialogPopUp();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You can only add 4 videos")));
                  }
                }),
          ),
          compFile.isNotEmpty
              ? Center(
                  child: Text(
                  'Click below to preview the video',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ))
              : Text(''),
          compFile.isNotEmpty
              ? Expanded(
                  child: SingleChildScrollView(
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: ClampingScrollPhysics(),
                      itemCount: compFile.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        // crossAxisSpacing: 10,
                        // mainAxisSpacing: 10,
                        //childAspectRatio: 0.618
                      ),
                      // padding: EdgeInsets.all(16),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        // print("comfilessss  $compFile");
                        return Container(
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 0),
                                blurRadius: 8,
                                color: Colors.black12,
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(0.0),
                            child: videoPlayerControllerList[index].value.isInitialized
                                ? AspectRatio(
                                    aspectRatio: videoPlayerControllerList[index].value.aspectRatio,
                                    child: Stack(
                                      children: <Widget>[
                                        Container(
                                          margin: EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                offset: Offset(2, 2),
                                                blurRadius: 1,
                                                color: Color.fromRGBO(0, 0, 0, 0.1),
                                              )
                                            ],
                                            borderRadius: BorderRadius.all(Radius.circular(30.0)),
                                          ),
                                          child: GestureDetector(
                                              onTap: () {
                                                videoPlayerControllerList[index].value.isPlaying ? videoPlayerControllerList[index].pause() : videoPlayerControllerList[index].play();
                                                // print("check   ${videoPlayerControllerList[index]}");
                                              },
                                              child: VideoPlayer(videoPlayerControllerList[index])),
                                        ),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: GestureDetector(
                                            onTap: () {
                                              compFile.removeAt(index);
                                              videoPlayerControllerList.removeAt(index);
                                              // print('delete image from List');
                                              setState(() {});
                                            },
                                            child: Image.asset(
                                              'assets/cancel.png',
                                              height: 35,
                                              width: 30,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Container(),
                          ),
                        );
                      },
                    ),
                  ),
                )
              : Container(),
          /*Center(
                    child: Container(
                      width: 330,
                      height: 270,
                      child: Card(
                        elevation: 8,
                        child: videoPlayerController.value.isInitialized
                            ? AspectRatio(
                                aspectRatio:
                                    videoPlayerController.value.aspectRatio,
                                child: Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        offset: Offset(2, 2),
                                        blurRadius: 12,
                                        color: Color.fromRGBO(0, 0, 0, 0.16),
                                      )
                                    ],
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(30.0)),
                                  ),
                                  child: GestureDetector(
                                      onTap: () {
                                        videoPlayerController.value.isPlaying
                                            ? videoPlayerController.pause()
                                            : videoPlayerController.play();
                                      },
                                      child:
                                          VideoPlayer(videoPlayerController)),
                                ),
                              )
                            : Container(),
                      ),
                    ),
                  )
              : Container(),*/
          compFile.isNotEmpty
              ? Center(
                  child: GestureDetector(
                    onTap: () {
                      sendDataToServer(userId, id, compFile);
                      // print("Data to Send $compFile");
                    },
                    child: Container(
                      width: 300,
                      height: 40,
                      margin: EdgeInsets.all(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.all(Radius.circular(6.0))),
                      child: Text(
                        'Submit',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                )
              : Container()
        ],
      ),
    );
  }

  void sendDataToServer(String userId, String lId, List<File> videoFiles) async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Uploading Data',
        title: "Please Wait....");
    var response = await FormServices.uploadVideoAnalyser(userId, lId, videoFiles);
    var jsonString = response.body;
    var jsonMap = jsonDecode(jsonString);
    // print("mappp  $jsonMap");
    var msg = jsonMap['status'];
    Get.back();
    if (response.statusCode == 200) {
      syncAllLocation();
      var snackBar = SnackBar(
        content: Text(msg),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // Get.back(result: true);
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back();
    }
  }

  Future<String> fetchPath() async {
    // String path = await ExtStorage.getExternalStoragePublicDirectory(
    //     ExtStorage.DIRECTORY_PICTURES);
    // return path;
    Directory? path = await getExternalStorageDirectory();
    return path?.path ??'';
  }

  void dialogPopUp() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Choose..",
              style: TextStyle(color: Colors.black, fontSize: 20.0, fontWeight: FontWeight.bold),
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
    final picker = ImagePicker();
    final videoFile = await picker.pickVideo(source: ImageSource.camera, maxDuration: const Duration(seconds: 60));
    // final videoFile = await ImagePicker().getVideo(
    //     source: ImageSource.camera, maxDuration: const Duration(seconds: 60));

    if (videoFile != null) {
      File file = File(videoFile.path);

      setState(() {
        vFile = file;
        if (vFile != null) {
          compressVideo(vFile!);
        } else {
          // print("No file selected");
        }

        // videosize(vFile);
      });
    }
  }

  Future pickImageFromGallery() async {
    final picker = ImagePicker();
    final videoFile = await picker.pickVideo(source: ImageSource.gallery);

    if (videoFile != null) {
      File file = File(videoFile.path);
      setState(() {
        vFile = file;
        // videosize(vFile);
        if (vFile != null) {
          compressVideo(vFile!);
        } else {
          // print("No file selected");
        }

      });
    }
  }

  Future videosize(File file) async {
    final size = await file.length();
    setState(() {
      videoSize = size;
    });
  }

  Future compressVideo(File file) async {
    CoolAlert.show(
      widget: WillPopScope(child: Container(), onWillPop: () => Future.value(false)),
      barrierDismissible: false,
      context: context,
      type: CoolAlertType.loading,
      text: 'Compressing Video Please Wait...',
      animType: CoolAlertAnimType.slideInDown,
    );
    final info = await VideoCompressApi.compressVideo(file);
    compressInfo = info;
    // print("infoooo   $info");

    if (info != null) {
      // compFile =file;
      // compFile = compressInfo.file;
      if (compressInfo?.file != null) {
        compFile.add(compressInfo!.file!);

        // Ensure compressInfo.file is not null before using it
        videoPlayerControllerList.add(
          VideoPlayerController.file(compressInfo!.file!)
            ..initialize().then((_) {
              setState(() {});
            }),
        );
        // print(compFile);
      }

      // videoPlayerControllerList.add(VideoPlayerController.file(compressInfo.file)..initialize().then((_) {
      //       setState(() {});
      //     }));
      // videosize(compFile);
      // videoPlayerController = VideoPlayerController.file(compressInfo.file)
      //   ..initialize().then((_) {
      //     setState(() {});
      //   });
    }
    // print(compFile);
    // print(compFile.length);
    Get.back();
    setState(() {});
  }

  fetchLocation() async {
    var allLocationStatus = locationStatusDao?.getAllLocationStatus();
    allLocationStatusModelList = allLocationStatus??[];
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;
  }

  void syncAllLocation() async {
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Syncing Data',
        title: "Please Wait....");
    List<SurveyStats> surveyStats = [];
    for (int i = 0; i < allLocationStatusModelList.length; i++) {
      SurveyStats survey = SurveyStats(
        locationId: allLocationStatusModelList[i].lId,
        analyserSurvey: analyserSurveyDao?.getSelectedSurveyDetail(allLocationStatusModelList[i].lId ??'').isNotEmpty,
        brokerSurvey: brokerSurveyDao?.getSelectedSurveyDetail(allLocationStatusModelList[i].lId ??'').isNotEmpty,
      );

      surveyStats.add(survey);
    }
    var response = await FormServices.getAllLocation(lists[0], lists[1], "", "1", "");
    storeData(response);
  }

  storeData(var response) async {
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

      for (int i = 0; i < responseLocation.scheduleMeeting.length; i++) {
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
    Get.back();
    Get.back(result: true);
  }
}
