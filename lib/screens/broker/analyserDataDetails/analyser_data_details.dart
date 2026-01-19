import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:video_player/video_player.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/survey_model.dart';
// import 'package:wellness1/screens/broker/analyserDataDetails/video_FullScreen.dart';
import 'package:wellness1/model/survey_model.dart';
import 'package:wellness1/screens/broker/analyserDataDetails/video_full_screen.dart';
import 'package:wellness1/screens/drawerScreen/reusable_pdf_widget.dart';
import 'package:wellness1/services/form1services.dart';
import '../../../Hive/HiveDao/location_details_hive_dao.dart';
import '../../../Hive/HiveDao/location_form1_hive_dao.dart';
import '../../../Hive/HiveDao/location_form2_hive_dao.dart';
import '../../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../../Hive/HiveDao/user_details_hive_dao.dart';
import '../../../Hive/hiveModel/location_details_hive_model.dart';
import '../../../Hive/hiveModel/location_form1_hive_model.dart';
import '../../../Hive/hiveModel/location_form2_hive_model.dart';
import '../../../Hive/hiveModel/location_status_hive_model.dart';

class AnalyserDataDetails extends StatefulWidget {
  const AnalyserDataDetails({super.key});

  @override
  _AnalyserDataDetailsState createState() => _AnalyserDataDetailsState();
}

class _AnalyserDataDetailsState extends State<AnalyserDataDetails> {
  String id = Get.arguments[0]??"";
  String type = Get.arguments[1]??"";
  LocationDetailsHiveDao? locationDetailsHiveDao;
  LocationStatusHiveDao? locationStatusHiveDao;
  UserDetailsHiveDao? userDetailsHiveDao;
  LocationForm1HiveDao? form1HiveDao;
  LocationForm2HiveDao? form2HiveDao;
  List<LocationDetailsHiveModel> locationDetailsModelList = [];
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<UserDetailsHiveModel> userDetailsModelList = [];
  List<LocationForm1HiveModel> locationForm1ResponseModelList = [];
  List<LocationForm2HiveModel> locationForm2ResponseModelList = [];
  var responseResult = SurveyModel();
  var jsonString, jsonMap;
  bool isLoading=false, noDetails = false;
  int length = 0;
  bool _allowWriteFile = false;
  String progress = "";
  Dio dio = Dio();
  List<VideoPlayerController> videoPlayerControllerList = [];

  VideoPlayerController? videoPlayerController;
  Future<void>? videoPlayerFuture;
  List<Future<void>> videoPlayerFutureList = [];

  ///testing url
  // String url = "http://kanishkatech.com/wellness/Android/uploaded_videos/";

  /// main url
  String url = "https://ksoftpl.com/wellness/Android/uploaded_videos/";

  @override
  void initState() {
    isLoading = true;
    locationDetailsHiveDao = LocationDetailsHiveDao();
    locationStatusHiveDao = LocationStatusHiveDao();
    userDetailsHiveDao = UserDetailsHiveDao();
    form1HiveDao = LocationForm1HiveDao();
    form2HiveDao = LocationForm2HiveDao();
    fetchDetails();

    super.initState();
  }

  void fetchDetails() async {
    debugPrint('okdfjg1$id');

    var details = locationDetailsHiveDao?.getSelectedLocationDetail(id);
    var status = locationStatusHiveDao?.getSelectedLocationStatus(id);
    debugPrint('okdfjg23${status?[0].lAnalyser??''}');
    debugPrint('okdfjg21${status?[0].lAnalyser??''}');

    locationDetailsModelList = details ??[];
    locationStatusModelList = status ??[];
    debugPrint('okdfjg2$locationStatusModelList');

    var form1Response = form1HiveDao?.getSelectedForm1Response(id, locationStatusModelList[0].lAnalyser??"");
    locationForm1ResponseModelList = form1Response ??[];
    var form2Response = form2HiveDao?.getSelectedForm2Response(id, locationStatusModelList[0].lAnalyser??"");
    debugPrint('okdfjg15$form2Response');
    locationForm2ResponseModelList = form2Response??[];
    debugPrint('okdfjg3$locationForm2ResponseModelList  ///${locationStatusModelList[0].lAnalyser??''}');

    var userDetails = userDetailsHiveDao?.getUserDetailsById(locationStatusModelList[0].lAnalyser??'');
    debugPrint('okdfjg11$userDetails');

    userDetailsModelList = userDetails??[];
    debugPrint('okdfjg4$userDetailsModelList');

    if (userDetailsModelList.isNotEmpty) {
      debugPrint('okdfjg5');

      var response = await FormServices.getSurveyAnswers(userDetailsModelList[0].uType??"", id??'');
      debugPrint('okdfjg7');

      if (response != null) {
        debugPrint('okdfjg6');

        if (response.statusCode == 200) {
          debugPrint('responcehttp ${response.body}');
          jsonString = response.body;

          jsonMap = json.decode(jsonString);
          length = jsonMap.length;
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Server Problem")));
      }
    }
    isLoading = false;
    if (locationDetailsModelList[0].analyserVideo != null) {
      videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(url+(locationDetailsModelList[0].analyserVideo??"")));
      videoPlayerFuture = videoPlayerController?.initialize();
      videoPlayerController?.setLooping(true);
    }
    setState(() {});
  }

  String formVideoUrl(String path) {
    return url + path;
  }

  @override
  void dispose() {
    if (videoPlayerController != null) {
      videoPlayerController?.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(backgroundColor: Colors.white, appBar: buildAppBar(), body: body()));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "WF Lead App",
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
          fontSize: 19.0,
        ),
      ),
    );
  }

  Widget body() {
    return Container(
      width: MediaQuery.of(context).size.width * 1,
      height: MediaQuery.of(context).size.height * 1,
      color: Colors.white30,
      //decoration: boxDecoration(0.0),
      child: isLoading
          ? Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
              ),
            )
          : !(userDetailsModelList.isNotEmpty /* userDetailsModelList.length == 0*/)
              ? Center(
                  child: Text("No Details Available"),
                )
              : SingleChildScrollView(child: buildScreen()),
    );
  }

  Widget buildScreen() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 5,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Analyser Survey Review",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 2,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Filled By: ${userDetailsModelList[0].uName ?? "ad"}",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          length > 0 ? buildListView() : Container(),
          length > 0
              ? SizedBox(
                  height: 10,
                )
              : Container(),
          length > 0
              ? Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                )
              : Container(),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Analyser Rating Review",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 17.0,
              ),
            ),
          ),
          SizedBox(
            height: 3.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 8, right: 8),
            decoration: BoxDecoration(
                color: Colors.cyan,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFABABAB).withValues(alpha: 0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.circular(15.0))),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Rating given by analyser to broker: ${locationDetailsModelList[0].aRatingFrL} star",
                    style: TextStyle(
                      shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                      color: Colors.black,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 15.0,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Rating given by analyser to location: ${locationDetailsModelList[0].aRatingFrB} star",
                    style: TextStyle(
                      shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                      color: Colors.black,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 15.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 3.0,
          ),
          locationForm1ResponseModelList.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                )
              : Container(),
          locationForm1ResponseModelList.isNotEmpty
              ? Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Text("Analyser Form 1 Response", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
                )
              : Container(),
          SizedBox(
            height: 10.0,
          ),
          locationForm1ResponseModelList.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                )
              : Container(),
          locationForm1ResponseModelList.isNotEmpty ? buildSecondListView() : Container(),
          SizedBox(
            height: 10,
          ),
          locationDetailsModelList[0].analyserVideo != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                )
              : Container(),
          locationDetailsModelList[0].analyserVideo != null
              ? Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Text("Analyser Video", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
                )
              : Container(),
          locationDetailsModelList[0].analyserVideo != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                )
              : Container(),
          SizedBox(
            height: 10.0,
          ),
          locationDetailsModelList[0].analyserVideo != null ? buildAnalyserVideo() : Container(),
          SizedBox(
            height: 10,
          ),
          type != "3" ? buildPdfView() : Container(),
          type != "3" ? SizedBox(height: 10) : Container(),
          locationForm2ResponseModelList.isNotEmpty
              ? Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Text("Form 2 SWOT Analysis", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
                )
              : Container(),
          SizedBox(
            height: 5.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          locationForm2ResponseModelList.isNotEmpty ? buildThirdPart1View() : Container(),
          locationForm2ResponseModelList.isNotEmpty ? buildThirdPart2View() : Container(),
          locationForm2ResponseModelList.isNotEmpty ? buildThirdPart3View() : Container(),
          locationForm2ResponseModelList.isNotEmpty ? buildThirdPart4View() : Container(),
          locationForm2ResponseModelList.isNotEmpty ? buildThirdPart5View() : Container(),
          SizedBox(
            height: 15.0,
          ),
        ],
      ),
    );
  }

  Widget buildAnalyserVideo() {
    String jsonString = locationDetailsModelList[0].analyserVideo??"";
    try {
      /// For new multiple Video format
      List<dynamic> videoList = json.decode(jsonString);
      for (int i = 0; i < videoList.length; i++) {
        String url = formVideoUrl(videoList[i]);
        videoPlayerControllerList.add(VideoPlayerController.network(url));
        videoPlayerFutureList.add(videoPlayerControllerList[i].initialize());
        videoPlayerControllerList[i].setLooping(true);
      }
      return SizedBox(
        height: 240,
        child: ListView.builder(
            itemCount: videoList.length,
            physics: ClampingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  SizedBox(
                    width: 280,
                    height: 270,
                    child: FutureBuilder(
                      future: videoPlayerFutureList[index],
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          return AspectRatio(
                            aspectRatio: videoPlayerControllerList[index].value.aspectRatio,
                            child: GestureDetector(
                                onTap: () {
                                  // Get.to(VideoFullScreen(), arguments: [id, "$url${videoList[index]}"]);
                                  Get.to(VideoFullScreen(), arguments: [id, "${videoList[index]}"]);
                                  // videoPlayerController.value.isPlaying
                                  //     ? videoPlayerController.pause()
                                  //     : videoPlayerController.play();
                                },
                                child: VideoPlayer(videoPlayerControllerList[index])),
                          );
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  )
                ],
              );
            }),
      );
    } catch (e) {
      /// For Old single video format
      return SizedBox(
        width: 330,
        height: 270,
        child: FutureBuilder(
          future: videoPlayerFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return AspectRatio(
                aspectRatio: videoPlayerController?.value.aspectRatio??9/9,
                child: GestureDetector(
                    onTap: () {
                      Get.to(VideoFullScreen(), arguments: [id, "$url${locationDetailsModelList[0].analyserVideo}"]);
                      // Get.to(VideoFullScreen(), arguments: [id, "${locationDetailsModelList[0].analyserVideo}"]);

                      // videoPlayerController.value.isPlaying
                      //     ? videoPlayerController.pause()
                      //     : videoPlayerController.play();
                    },
                    child: VideoPlayer(videoPlayerController ?? VideoPlayerController.asset('assets/default_video.mp4')),
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      );
    }
  }

  Widget buildPdfView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
        Container(
          margin: EdgeInsets.only(left: 10),
          child: Text("Life Cycle First Cut", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
        ),
        SizedBox(
          height: 5.0,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
        GestureDetector(
          onTap: () {
            if (locationDetailsModelList[0].lifeCycleFirstCut != null) {
              checkExistence(locationDetailsModelList[0].lifeCycleFirstCut ??"");
            }
          },
          child: Container(
            margin: EdgeInsets.all(10),
            height: 70,
            width: MediaQuery.of(context).size.width * 1,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.black45,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFABABAB).withValues(alpha: 0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.circular(8.0))),
            child: Row(
              children: [
                Icon(Icons.picture_as_pdf, size: 40, color: Colors.redAccent),
                SizedBox(width: 10),
                Flexible(
                    child: Text(
                  locationDetailsModelList[0].lifeCycleFirstCut != null ? "${locationDetailsModelList[0].lifeCycleFirstCut}" : "NA",
                  style: TextStyle(
                    shadows: [BoxShadow(color: Colors.white54.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w500,
                    fontSize: 15.0,
                  ),
                ))
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget buildListView() {
    return Container(
      margin: EdgeInsets.only(top: 7, right: 7, bottom: 7),
      padding: EdgeInsets.only(top: 6, bottom: 6, right: 5, left: 5),
      decoration: BoxDecoration(
          color: Colors.transparent,
          // boxShadow: [
          //   BoxShadow(
          //     color: Color(0xFFABABAB).withValues(alpha: 0.7),
          //     blurRadius: 4.0,
          //     spreadRadius: 3.0,
          //   ),
          // ],
          borderRadius: BorderRadius.all(Radius.circular(15.0))),
      child: ListView.builder(
          itemCount: jsonMap.length,
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            // index == 10 ? print(jsonMap[index]) : print(null);
            return FadeAnimation(
              0.3,
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                    color: Color(0xFFABABAB).withValues(alpha: 0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ], color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(8.0))),
                margin: EdgeInsets.all(5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Q.${index + 1} ${jsonMap[index]['question']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white54.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: Colors.black,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ),
                    ),
                    SizedBox(
                      height: 2,
                    ),
                    fetchDynamicAns(jsonMap, index),
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 10.0),
                    //   child: Divider(
                    //     thickness: 2.0,
                    //     color: Colors.black,
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget fetchDynamicAns(var jsonMap, int index) {
    var jString = jsonMap[index]['ls_answer_with_marks'];
    if (jString != null) {
      String ans = "";
      var map = jsonDecode(jString);
      String type = jsonMap[index]['question_type'];
      if (type == "11") {
        ans += map['marks'];
        return Text(ans,
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.green,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ));
      } else if (type == "7") {
        if (map['option_labels'].length > 0) {
          return ListView.builder(
              itemCount: map['option_labels'].length,
              physics: ClampingScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Text("${map['option_labels'][index]['option_label_name']}",
                    style: TextStyle(
                      shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                      color: Colors.green,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 15.0,
                    ));
              });
        }
      } else {
        var subOption;
        try {
          subOption = map['sub_options'];
        } catch (e) {
          subOption = null;
        }
        if (subOption == null) {
          var optionLabelMap;
          try {
            optionLabelMap = map['option_label_name'];
            ans += optionLabelMap;
          } catch (e) {
            return Container();
          }
          return Text(ans,
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.green,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ));
        } else {
          if (subOption.length > 0) {
            return ListView.builder(
                itemCount: subOption.length,
                physics: ClampingScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Text(
                      "${subOption[index]['sub_ans_label']}  "
                      "${subOption[index]['sub_ans']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: Colors.green,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ));
                });
          } else {
            ans += subOption['marks'];
            return Text(ans,
                style: TextStyle(
                  shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                  color: Colors.green,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ));
          }
        }
      }
    } else {
      var jString = jsonMap[index]['ls_answer'];
      return Text("$jString",
          style: TextStyle(
            shadows: [BoxShadow(color: Colors.white.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
            color: Colors.green,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ));
    }

    return Container();
  }

  Widget buildSecondListView() {
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: locationForm1ResponseModelList.length,
        itemBuilder: (context, index) {
          var jsonStr = locationForm1ResponseModelList[index].responseJson;
          var jsonMapr = json.decode(jsonStr ??"");
          return FadeAnimation(
            0.2,
            Container(
              padding: EdgeInsets.all(6),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFABABAB).withValues(alpha: 0.7),
                      blurRadius: 4.0,
                      spreadRadius: 3.0,
                    ),
                  ],
                  borderRadius: BorderRadius.all(Radius.circular(8.0))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Question: ${jsonMapr['question']}",
                    style: TextStyle(
                      shadows: [BoxShadow(color: Colors.white54.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                      color: Colors.black,
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w600,
                      fontSize: 15.0,
                    ),
                  ),
                  jsonMapr['remark'] != ""
                      ? SizedBox(
                          height: 2,
                        )
                      : Container(),
                  jsonMapr['remark'] != ""
                      ? Text(
                          "Remark: ${jsonMapr['remark']}",
                          style: TextStyle(
                            shadows: [BoxShadow(color: Colors.white54.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                            color: Colors.black,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 15.0,
                          ),
                        )
                      : Container(),
                  SizedBox(
                    height: 2,
                  ),
                  Text("Response: ${jsonMapr['response']}",
                      style: TextStyle(
                        shadows: [BoxShadow(color: Colors.white54.withValues(alpha: 0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                        color: jsonMapr['response'].toString().toLowerCase() == "no" ? Colors.red : Colors.green,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      )),
                  // Padding(
                  //   padding: const EdgeInsets.only(right: 20.0),
                  //   child: Divider(
                  //     thickness: 2.0,
                  //     color: Colors.black,
                  //   ),
                  // ),
                ],
              ),
            ),
          );
        });
  }

  Widget buildThirdPart1View() {
    var jsonList = json.decode(locationForm2ResponseModelList[0].sAnalysisJson??"");
    return FadeAnimation(
      0.2,
      Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Color(0xFF297FB8),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              " * Strength",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 17.0,
              ),
            ),
            SizedBox(
              height: 5.0,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: jsonList.length,
                itemBuilder: (context, index) {
                  int no = index + 1;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            no.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                jsonList[index],
                                style: TextStyle(
                                  /* shadows: [
                                    BoxShadow(
                                        color: Colors.white54.withOpacity(0.4),
                                        blurRadius: 10.0,
                                        spreadRadius: 1.0)
                                  ],*/
                                  color: Colors.white,
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3,
                      )
                    ],
                  );
                }),
            SizedBox(
              height: 5.0,
            ),
            // Padding(
            //   padding: const EdgeInsets.only(right: 20.0),
            //   child: Divider(
            //     thickness: 2.0,
            //     color: Colors.black,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildThirdPart2View() {
    var jsonList = json.decode(locationForm2ResponseModelList[0].wAnalysisJson??'');
    return FadeAnimation(
      0.3,
      Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Color(0xD3C1392B),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" * Weakness",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 17.0,
                )),
            SizedBox(
              height: 5.0,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: jsonList.length,
                itemBuilder: (context, index) {
                  int no = index + 1;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            no.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(7.0),
                              child: Text(jsonList[index],
                                  style: TextStyle(
                                    /* shadows: [
                                      BoxShadow(
                                          color:
                                              Colors.white54.withOpacity(0.4),
                                          blurRadius: 10.0,
                                          spreadRadius: 1.0)
                                    ],*/
                                    color: Colors.white,
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.0,
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3,
                      )
                    ],
                  );
                }),
            SizedBox(
              height: 5.0,
            ),
            // Padding(
            //   padding: const EdgeInsets.only(right: 20.0),
            //   child: Divider(
            //     thickness: 2.0,
            //     color: Colors.black,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildThirdPart3View() {
    var jsonList = json.decode(locationForm2ResponseModelList[0].oAnalysisJson ??"");
    return FadeAnimation(
      0.4,
      Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Color(0xCDF39C11),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" * Opportunity",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 17.0,
                )),
            SizedBox(
              height: 5.0,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: jsonList.length,
                itemBuilder: (context, index) {
                  int no = index + 1;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            no.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                          Flexible(
                            child: Container(
                              margin: EdgeInsets.all(7),
                              child: Text(jsonList[index],
                                  style: TextStyle(
                                    /* shadows: [
                                      BoxShadow(
                                          color:
                                              Colors.white54.withOpacity(0.4),
                                          blurRadius: 10.0,
                                          spreadRadius: 1.0)
                                    ],*/
                                    color: Colors.white,
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.0,
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3,
                      )
                    ],
                  );
                }),
            SizedBox(
              height: 5.0,
            ),
            // Padding(
            //   padding: const EdgeInsets.only(right: 20.0),
            //   child: Divider(
            //     thickness: 2.0,
            //     color: Colors.black,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildThirdPart4View() {
    var jsonList = json.decode(locationForm2ResponseModelList[0].tAnalysisJson??"");
    return FadeAnimation(
      0.5,
      Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Color(0xFF16A086),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" * Threat",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 17.0,
                )),
            SizedBox(
              height: 5.0,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: jsonList.length,
                itemBuilder: (context, index) {
                  int no = index + 1;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            no.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                          Flexible(
                            child: Container(
                              margin: EdgeInsets.all(7),
                              child: Text(jsonList[index],
                                  style: TextStyle(
                                    /* shadows: [
                                      BoxShadow(
                                          color:
                                              Colors.white54.withOpacity(0.4),
                                          blurRadius: 10.0,
                                          spreadRadius: 1.0)
                                    ],*/
                                    color: Colors.white,
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.0,
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3,
                      )
                    ],
                  );
                }),
            SizedBox(
              height: 5.0,
            ),
            // Padding(
            //   padding: const EdgeInsets.only(right: 20.0),
            //   child: Divider(
            //     thickness: 2.0,
            //     color: Colors.black,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildThirdPart5View() {
    var jsonList = json.decode(locationForm2ResponseModelList[0].rAnalysisJson??"");
    return FadeAnimation(
      0.6,
      Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Color(0xC921CBDB),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFABABAB).withValues(alpha: 0.7),
                blurRadius: 4.0,
                spreadRadius: 3.0,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(15.0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" * Recommendation",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 17.0,
                )),
            SizedBox(
              height: 5.0,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: jsonList.length,
                itemBuilder: (context, index) {
                  int no = index + 1;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            no.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                          Flexible(
                            child: Container(
                              margin: EdgeInsets.all(7),
                              child: Text(jsonList[index],
                                  style: TextStyle(
                                    /*shadows: [
                                      BoxShadow(
                                          color:
                                              Colors.white54.withOpacity(0.4),
                                          blurRadius: 10.0,
                                          spreadRadius: 1.0)
                                    ],*/
                                    color: Colors.white,
                                    fontFamily: "Sofia",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.0,
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 3,
                      )
                    ],
                  );
                }),
            SizedBox(
              height: 5.0,
            ),
          ],
        ),
      ),
    );
  }

  void checkExistence(String pdfString) async {
    String url = baseUrl + downloadUrl + pdfString;
    log('url$url');
    String extension = url.substring(url.lastIndexOf("/"));
    getDirectoryPath().then((value) {
      File f = File("$value$extension");
      if (f.existsSync()) {
        // print("analyser_data_details.darat : ${f.path}");
        // Navigator.push(context, MaterialPageRoute(builder: (context) {
        //   return PDFScreen();
        // }));
        // Get.to(PDFScreen(), arguments: [f.path]);
        Get.to(
            ReusablePDFViewer(
              localPdfPath: f.path,
            ),
            arguments: [f.path]);
        return;
      } else {
        downloadFile(url, "$value/$extension");
      }
    });
  }

  Future<String> getDirectoryPath() async {
    List<Directory>? path = await getExternalStorageDirectories(type: StorageDirectory.pictures);
    File dirs = File("${path?[0].path??""}/.wellness/pdf/");
    // Directory directory = await  Directory(dirs.path + '/' + 'dir')
    //     .create(recursive: true);
    // Directory appDocDirectory = await getApplicationDocumentsDirectory();
    //
    // Directory directory =
    //     await new Directory(appDocDirectory.path + '/' + 'dir')
    //         .create(recursive: true);

    return dirs.path;
  }

  Future downloadFile(String url, path) async {
    if (!_allowWriteFile) {
      requestWritePermission();
    }
    try {
      await dio.download(url, path, onReceiveProgress: (rec, total) {
        setState(() {
          isLoading = true;
          progress = "${((rec / total) * 100).toStringAsFixed(0)}%";
          // print(progress);
          if (progress == "100%") {
            isLoading = false;
          }
        });
      });
      if (!isLoading) {
        var snackBar = SnackBar(
          content: Text('Downloaded, Tap again to Open'),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    } catch (e) {
      // print(e.toString());
    }
  }

  requestWritePermission() async {
    if (await Permission.storage.request().isGranted) {
      setState(() {
        _allowWriteFile = true;
      });
    }
  }
}

class PDFScreen extends StatelessWidget {
  const PDFScreen({super.key});

  // final String pathPDF = "";

  // PDFScreen(pathPDF);

  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    String pathPDF = Get.arguments[0];
    // print("pathPDF     $pathPDF");
    return ReusablePDFViewer(
      localPdfPath: File(pathPDF).toString(),
    );
    // return SfPdfViewer.file(
    //   File(pathPDF),
    //   key: _pdfViewerKey,
    // );
  }
}
