import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:cool_alert/cool_alert.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Database/AnalyserSurveyDB/analyser_survey_details_dao.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/BrokerSurveyDB/broker_survey_details_dao.dart';
import 'package:wellness1/Database/LocationStatusDB/location_status_dao.dart';
import 'package:wellness1/Database/ScheduleMeetingDB/schedule_meeting_dao.dart';
import 'package:wellness1/Database/UserLocationDB/user_location_dao.dart';
import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/HiveDao/location_status_hive_dao.dart';
import 'package:wellness1/Hive/HiveDao/user_location_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/analyser_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/broker_survey_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_form2_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/schedule_meeting_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/user_location_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/verifier_response_hive_model.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/create_contact_response_model.dart';
import 'package:wellness1/model/login_general_model.dart';
import 'package:wellness1/model/sync_location_model.dart';
import 'package:wellness1/prefrences/shared_value.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/analyser/approved_location_controller.dart';
import 'package:wellness1/screens/analyser/approved_location_screen.dart';
import 'package:wellness1/screens/broker/brokerAllLocation/brokerAllLocation.dart';
import 'package:wellness1/screens/drawerScreen/agreement_pdf.dart';
import 'package:wellness1/screens/drawerScreen/ticket_list_screen.dart';
import 'package:wellness1/screens/signInScreen/sign_in.dart';
import 'package:wellness1/services/form1services.dart';

class AnalyserHome extends StatefulWidget {
  const AnalyserHome({ super.key});
  static String routeName = "/analyser";

  @override
  _AnalyserHomeState createState() => _AnalyserHomeState();
}

class _AnalyserHomeState extends State<AnalyserHome> {
  final citiesSelected = TextEditingController();
  final countriesSelected = TextEditingController();
  String selectCity = "";
  String selectCountry = "";
  var responseResult = LoginGeneral();
  List<String> regionList = [];
  List<String> subRegionList = [];
  var jsonString, jsonMap;
  String fromTo = "From To Location";
  String? name, email, pass;
  String cameFromMain = "Analyser";
  List<String> lists = [];
  LocationStatusDao? locationStatusDao;
  BrokerSurveyDao? brokerSurveyDao;
  AnalyserSurveyDao? analyserSurveyDao;
  UserLocationsDao? userLocationsDao;
  ScheduleMeetingDao? scheduleMeetingDao;
  List<LocationStatusModel> allLocationStatusModelList = [];
  int allLocationSize = 0, appLocationSize = 0, rejLocationSize = 0;
  int penLocationSize = 0, upLocationSize = 0, newLocationSize = 0;
  final approvedLocationController = Get.put(ApprovedLocationController());
  int intentAppSize = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      getData();
    });
  }

  getData() async {
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data');
    List<String> prefList = await UserPreferences.getDataList();
    lists = prefList;
    setState(() {});
    callLocation();
  }

  setCounting() async {
    var response =
        await FormServices.getAllLocation(lists[0], lists[1], "", "1", "");
    if (response == null) {
      Get.back();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Server Problem")));
    } else {
      storeData(response);
    }
    // storeData(response);
    setState(() {});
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
      // print(jsonString);
      jsonMap = json.decode(jsonString);
    }
    responseMessage = jsonMap['msg'];
    if (responseMessage == "SUCCESS") {
      responseLocation = SyncLocation.fromJson(jsonMap);

      for (int i = 0; i < responseLocation.locationMaster.length; i++) {
        final newLocation = LocationStatusHiveModel.fromJson(
            responseLocation.locationMaster[i]);
        debugPrint('new location ${newLocation.lName}//// ${newLocation.lAnalyser}');
        locationStatusBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationDetails.length; i++) {
        final newLocation = LocationDetailsHiveModel.fromJson(
            responseLocation.locationDetails[i]);
        locationDetailBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.scheduleMeeting.length; i++) {
        final newLocation = ScheduleMeetingHiveModel.fromJson(
            responseLocation.scheduleMeeting[i]);
        scheduleMeetingBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.allUsers.length; i++) {
        final userDetails = responseLocation.allUsers[i].toJson();
        final newLocation = UserDetailsHiveModel.fromJson(userDetails);
        userDetailBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationForm1Response.length; i++) {
        final locationForm1 =
            responseLocation.locationForm1Response[i].toJson();
        final newLocation = LocationForm1HiveModel.fromJson(locationForm1);
        locationForm1Box.add(newLocation);
      }

      for (int i = 0; i < responseLocation.locationForm2Response.length; i++) {
        final locationForm2 =
            responseLocation.locationForm2Response[i].toJson();
        final newLocation = LocationForm2HiveModel.fromJson(locationForm2);
        locationForm2Box.add(newLocation);
      }

      for (int i = 0; i < responseLocation.verifierResponse.length; i++) {
        final newLocation = VerifierResponseHiveModel.fromJson(
            responseLocation.verifierResponse[i]);
        verifierResponseBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.brokerSurvey.length; i++) {
        final brokerSurvey = responseLocation.brokerSurvey[i].toJson();
        final newLocation = BrokerSurveyDetailsHiveModel.fromJson(brokerSurvey);
        brokerSurveyBox.add(newLocation);
      }

      for (int i = 0; i < responseLocation.analyserSurvey.length; i++) {
        final analyserSurvey = responseLocation.analyserSurvey[i].toJson();
        final newLocation =
            AnalyserSurveyDetailsHiveModel.fromJson(analyserSurvey);
        analyserSurveyBox.add(newLocation);
      }
    }
    updateLocationCount();
  }

  updateLocationCount() async {
    final locationStatusHiveDao = LocationStatusHiveDao();
    final userLocationHiveDao = UserLocationHiveDao();

    if (selectCity != "" && selectCountry != "") {
      List<UserLocationHiveModel> region = userLocationHiveDao
          .getAllLocationsRegionWise(selectCity, selectCountry);
      var allLocation =
          locationStatusHiveDao.getAllSelectedLocationStatusRegionWise(
              region[0].rId ?? "", region[0].srId??'');
      allLocationSize = allLocation.length;
      allLocation = locationStatusHiveDao.getApprovedLocationRegionWise(
          region[0].rId??"", region[0].srId??"");
      appLocationSize = allLocation.length;
      allLocation = locationStatusHiveDao.getRejectedLocationRegionWise(
          region[0].rId??"", region[0].srId??"");
      rejLocationSize = allLocation.length;
      // allLocation =  locationStatusHiveDao.getPendingLocationRegionWise(
      //     region[0].rId, region[0].srId);
      // penLocationSize = allLocation.length;
      // allLocation =  locationStatusHiveDao.getUpComingLocationRegionWise(
      //     region[0].rId, region[0].srId);
      // upLocationSize = allLocation.length;
      calculatePendingRegionWise(allLocation, region);
      calculateUpComingRegionWise(allLocation, region);
      allLocation =
          locationStatusHiveDao.getNewSelectedLocationStatusRegionWise(
              region[0].rId??"", region[0].srId??"");
      newLocationSize = allLocation.length;
    } else {
      var allLocation = locationStatusHiveDao.getAllSelectedLocationStatus();
      allLocationSize = allLocation.length;
      allLocation = locationStatusHiveDao.getApprovedLocation();
      appLocationSize = allLocation.length;
      allLocation = locationStatusHiveDao.getRejectedLocation();
      rejLocationSize = allLocation.length;
      // allLocation =  locationStatusHiveDao.getPendingLocation();
      // penLocationSize = allLocation.length;
      // allLocation =  locationStatusHiveDao.getUpComingLocation();
      // upLocationSize = allLocation.length;
      calculatePending(allLocation);
      calculateUpComing(allLocation);
      allLocation = locationStatusHiveDao.getNewSelectedLocationStatus();
      newLocationSize = allLocation.length;
    }
    Get.back();
    setState(() {});
  }

  calculatePendingRegionWise(
      List<LocationStatusHiveModel> allLocation, region) async {
    penLocationSize = 0;
    List<LocationStatusHiveModel> temp = [];
    final locationStatusHiveDao = LocationStatusHiveDao();
    allLocation = locationStatusHiveDao.getPendingLocationRegionWiseForAnalyser(
        region[0].rId, region[0].srId, lists[0]);

    penLocationSize += allLocation.length;

    allLocation =
        locationStatusHiveDao.getPendingLocationRegionWiseForAnalyser2_1(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage2LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getPendingLocationRegionWiseForAnalyser2_2(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage6LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getPendingLocationRegionWiseForAnalyser2_3(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage2LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }
  }

  calculatePending(List<LocationStatusHiveModel> allLocation) async {
    penLocationSize = 0;
    List<LocationStatusHiveModel> temp = [];
    final locationStatusHiveDao = LocationStatusHiveDao();
    allLocation = locationStatusHiveDao.getPendingLocationForAnalyser(lists[0]);

    penLocationSize += allLocation.length;

    allLocation =
        locationStatusHiveDao.getPendingLocationForAnalyser2_1(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage2LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getPendingLocationForAnalyser2_2(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage6LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getPendingLocationForAnalyser2_3(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting = await scheduleMeetingDao?.getDataPending(
            temp[i].lStage2LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          penLocationSize += 1;
        }
      }
    }
  }

  calculateUpComingRegionWise(
      List<LocationStatusHiveModel> allLocation, region) async {
    final locationStatusHiveDao = LocationStatusHiveDao();
    upLocationSize = 0;
    List<LocationStatusHiveModel> temp = [];
    allLocation =
        locationStatusHiveDao.getUpComingLocationRegionWiseForAnalyser(
            region[0].rId, region[0].srId, lists[0]);

    upLocationSize += allLocation.length;

    allLocation =
        locationStatusHiveDao.getUpComingLocationRegionWiseForAnalyser2_1(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage2LsId ??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getUpComingLocationRegionWiseForAnalyser2_2(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage6LsId??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getUpComingLocationRegionWiseForAnalyser2_3(
            region[0].rId, region[0].srId, lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage2LsId??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }
  }

  calculateUpComing(List<LocationStatusHiveModel> allLocation) async {
    List<LocationStatusHiveModel> temp = [];
    final locationStatusHiveDao = LocationStatusHiveDao();
    upLocationSize = 0;
    allLocation =
        locationStatusHiveDao.getUpComingLocationForAnalyser(lists[0]);

    upLocationSize += allLocation.length;

    allLocation =
        locationStatusHiveDao.getUpComingLocationForAnalyser2_1(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage2LsId??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getUpComingLocationForAnalyser2_2(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage6LsId??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }

    allLocation =
        locationStatusHiveDao.getUpComingLocationForAnalyser2_3(lists[0]);
    if (allLocation.isNotEmpty) {
      temp = allLocation;
      for (int i = 0; i < temp.length; i++) {
        var scheduleMeeting =
            scheduleMeetingDao?.getDataUpcoming(temp[i].lStage2LsId??"", lists[0]);
        if (scheduleMeeting != null) {
          upLocationSize += 1;
        }
      }
    }
  }

  fetchLocation() async {
    var allLocationStatus = await locationStatusDao?.getAllLocationStatus();
    allLocationStatusModelList = allLocationStatus ??[];
    setState(() {});
    setCounting();
  }

  callLocation() async {
    List<UserLocationHiveModel> regions = [];
    List<String> region = [];
    regionList.clear();
    final userLocationHiveDao = UserLocationHiveDao();
    regions = userLocationHiveDao.getAllLocations();
    if (regions != null) {
      // print(regions.length);
      for (int i = 0; i < regions.length; i++) {
        if (!region.contains(regions.elementAt(i).rName)) {
          region.add(regions.elementAt(i).rName ??"");
        }
      }
    }
    setState(() {
      regionList = region;
    });
    setCounting();
  }

  fetchSubRegion(String text) async {
    updateLocationCount();
    List<String> subRegion = [];
    List<UserLocationHiveModel> subRegions = [];
    final userLocationHiveDao = UserLocationHiveDao();
    subRegions = userLocationHiveDao.getAllLocations();
    if (subRegions != null) {
      for (int i = 0; i < subRegions.length; i++) {
        if ((!subRegion.contains(subRegions.elementAt(i).srName)) &&
            subRegions.elementAt(i).rName == text) {
          subRegion.add(subRegions.elementAt(i).srName??"");
        }
      }
    }
    setState(() {
      subRegionList = subRegion;
    });
  }

  fetchFromTo(String region, String subRegion) async {
    String? s;
    if (region != "" && subRegion != "") {
      List<UserLocationHiveModel> fetchFromLocation = [];
      final userLocationHiveDao = UserLocationHiveDao();
      fetchFromLocation = userLocationHiveDao.getAllLocations();
      for (int i = 0; i < fetchFromLocation.length; i++) {
        if (fetchFromLocation.elementAt(i).rName == region &&
            fetchFromLocation.elementAt(i).srName == subRegion) {
          s = fetchFromLocation.elementAt(i).fromLocation??"" +
              " to " +
              (fetchFromLocation.elementAt(i).toLocation ??"");
        }
      }
    } else {
      s = "From To Location";
    }
    // List<UserLocationHiveModel> fetchFromLocation = [];
    // final userLocationHiveDao = UserLocationHiveDao();
    // fetchFromLocation = userLocationHiveDao.getAllLocations();
    // for (int i = 0; i < fetchFromLocation.length; i++) {
    //   if (fetchFromLocation.elementAt(i).rName == region &&
    //       fetchFromLocation.elementAt(i).srName == subRegion) {
    //     s = fetchFromLocation.elementAt(i).fromLocation +
    //         " to " +
    //         fetchFromLocation.elementAt(i).toLocation;
    //   }
    // }

    setState(() {
      fromTo = s ??"";
      if (fromTo.contains("All")) {
        fromTo = "All";
      } else if (fromTo.contains("Not")) {
        fromTo = "Not Specified";
      }
      CoolAlert.show(
          widget: WillPopScope(
              child: Container(), onWillPop: () => Future.value(false)),
          barrierDismissible: false,
          context: context,
          type: CoolAlertType.loading,
          text: 'Updating Count');
      updateLocationCount();
      // setCounting();
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => Future.value(false),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        drawer: buildDrawer(context),
        body: SizedBox(
          width: MediaQuery.of(context).size.width * 1,
          height: MediaQuery.of(context).size.height * 1,
          // decoration: boxDecoration(0.0),
          child: regionList.isEmpty
              ? Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
              : SingleChildScrollView(child: buildColumn()),
        ),
      ),
    );
  }

  Widget buildColumn() {
    return Padding(
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          buildDropDown(
              regionList, citiesSelected, "Select Region", "Search Region"),
          SizedBox(
            height: 10.0,
          ),
          buildDropDown(subRegionList, countriesSelected, "Select Sub-Region",
              "Search Sub-Region"),
          SizedBox(
            height: 20.0,
          ),
          FadeAnimation(0.2, _card()),
          // buildListTileLocation(),
          SizedBox(
            height: 30.0,
          ),
          buildmainColumn()
        ],
      ),
    );
  }

  Widget _card() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 15.0),
        child: Stack(
          children: <Widget>[
            Container(
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff66BB68),
                /* gradient: LinearGradient(
                    colors: [Color(0xff42E695), Color(0xff3BB2B8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF15EDED),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],*/
              ),
            ),
            /*Positioned(
              right: 0,
              bottom: 0,
              top: 0,
              child: CustomPaint(
                size: Size(100, 150),
                painter: CustomCardShapePainter(
                    12, Color(0xff42E695), Color(0xff3BB2B8)),
              ),
            ),*/
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    flex: 2,
                    child: Image.asset(
                      'assets/map.png',
                      height: 50.0,
                    ),
                  ),
                  Expanded(
                    flex: 7,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          fromTo,
                          style: TextStyle(
                            shadows: [
                              BoxShadow(
                                  color: Colors.black..withValues(alpha: 0.4),
                                  blurRadius: 10.0,
                                  spreadRadius: 5.0)
                            ],
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w500,
                            fontSize: 22.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildmainColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeAnimation(
          0.1,
          Text(
            "Welcome Analyser (${lists[2]})",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 18.0,
            ),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
            0.2,
            buildListTile('assets/newlocation.png', Color(0xFF87A7B3),
                "New Location", newLocationSize, 1)),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
          0.3,
          buildListTile('assets/allLocation.png', Color(0xFFF4A9A8),
              "All Location", allLocationSize, 2),
        ),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
            0.4,
            buildListTile('assets/pendingmeeting.png', Color(0xFF96BB7C),
                "Pending Meeting", penLocationSize, 3)),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
          0.5,
          buildListTile('assets/comingmeeting.png', Color(0xFF47597E),
              "Up Coming Meeting", upLocationSize, 4),
        ),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
            0.6,
            buildListTile('assets/approvelocation.png', Color(0xFF81D4FA),
                "Approved Location", appLocationSize, 5)),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
            0.7,
            buildListTile('assets/rejectedlocation.png', Color(0xFFB6C9F0),
                "Rejected Location", rejLocationSize, 6)),
        // SizedBox(
        //   height: 10.0,
        // ),
        // FadeAnimation(0.6, buildListTile('assets/intentLetter.png',Color(
        //     0xFFFAB581),  "Letter of Intent", intentAppSize, 7)),
        SizedBox(
          height: 15.0,
        ),
      ],
    );
  }

  Widget buildListTile(String image, Color _colors, String s, int i, int j) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          switchPage(j);
        },
        child: Row(
          children: [
            Container(
              height: 55.0,
              width: 55.0,
              decoration: BoxDecoration(
                  color: _colors,
                  boxShadow: [
                    BoxShadow(
                        color: _colors.withAlpha((0.6 * 255).round()),

                        blurRadius: 10.0,
                        spreadRadius: 4.0)
                  ],
                  borderRadius: BorderRadius.all(Radius.circular(8.0))),
              child: Center(
                child: Image.asset(
                  image,
                  height: 45.0,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Stack(
                children: [
                  Container(
                    height: 80.0,
                    width: MediaQuery.of(context).size.width - 130,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(

                              color: _colors.withAlpha((0.6 * 255).round()),
                              blurRadius: 10.0,
                              spreadRadius: 5.0)
                        ]),
                    child: Padding(
                      padding: const EdgeInsets.all(19.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            s,
                            style: TextStyle(
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 16.0),
                          ),
                          Text(
                            i.toString(),
                            style: TextStyle(
                                fontFamily: "Sofia",
                                fontWeight: FontWeight.w600,
                                fontSize: 16.0),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width - 145,
                        top: 27.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: CircleAvatar(
                        backgroundColor: _colors,
                        radius: 14.0,
                        child: Center(
                          child: Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                            size: 14.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void switchPage(int page) {
    if (page == 1) {
      Get.to(BrokerAllLocation(), arguments: [
        "New Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists
      ]);
    } else if (page == 2) {
      Get.to(BrokerAllLocation(), arguments: [
        "All Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists,
        appLocationSize.toString(),
        penLocationSize.toString(),
        rejLocationSize.toString()
      ]);
    } else if (page == 3) {
      Get.to(BrokerAllLocation(), arguments: [
        "Pen Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists
      ]);
    } else if (page == 4) {
      Get.to(BrokerAllLocation(), arguments: [
        "Up Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists
      ]);
    } else if (page == 5) {
      Get.to(BrokerAllLocation(), arguments: [
        "App Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists
      ]);
    } else if (page == 6) {
      Get.to(BrokerAllLocation(), arguments: [
        "Rej Location",
        citiesSelected.text,
        countriesSelected.text,
        cameFromMain,
        lists
      ]);
    } else {
      Get.to(ApprovedLocationScreen(), arguments: [
        lists[0],
        "Appr Location",
        citiesSelected.text,
        countriesSelected.text,
        "Analyser"
      ]);
    }
  }
  Widget buildDropDown(
      List<String> list,
      TextEditingController editingController,
      String s,
      String hints) {
    return Container(
      height: 60,
      padding: EdgeInsets.all(9),
      margin: EdgeInsets.only(right: 15, top: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
        color: Color(0xFFFDFDFD),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10.0,
              spreadRadius: 2.0)
        ],
      ),
      child: DropdownSearch<String>(
        items: (String text, LoadProps? props) async {
          return list; // ✅ Wrap in async function
        },
        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
            decoration: InputDecoration(
              labelText: hints,
              labelStyle: TextStyle(
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 18.0,
              ),
            ),
          ),
        ),
        dropdownBuilder: (context, selectedItem) => Text(
          selectedItem ?? "Select an option",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        onChanged: (String? value) {
          setState(() {
            if (editingController == citiesSelected) {
              selectCity = value ?? "";
              editingController.text = value ?? "";
              fetchSubRegion(editingController.text);
              if (selectCountry.isNotEmpty) {
                countriesSelected.text = "";
                selectCountry = "";
              }
              fromTo = "From To Location";
              fetchFromTo(selectCity, selectCountry);
            } else {
              selectCountry = value ?? "";
              editingController.text = value ?? "";
              fromTo = "From To Location";
              fetchFromTo(selectCity, selectCountry);
            }
          });
        },
      ),
    );
  }


  Widget buildDrawer(BuildContext context) {
    return Drawer(
        child: Container(
      color: Color(0xFF29303C),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: <Widget>[
              Container(
                height: 250.0,
                width: 250.0,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.only(bottomRight: Radius.circular(350.0)),
                  gradient: LinearGradient(
                      colors: [Color(0xff42E695), Color(0xff3BB2B8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 70.0, left: 20.0),
                child: Text(
                  " ${lists.isNotEmpty ? lists.elementAt(2) : 'Name'}",
                  style: TextStyle(
                      fontFamily: "Sofia",
                      fontWeight: FontWeight.w900,
                      fontSize: 35.0,
                      color: Colors.white),
                ),
              ),
            ],
          ),
          Flexible(
            child: ListView(
              children: <Widget>[
                InkWell(
                    onTap: () {
                      Get.to(AgreementPdfScreen(), arguments: [
                        "assets/Amenities.pdf",
                        "Amenities Agreement",
                        'https://wellness-uat.kanishkatech.com/wellness/assets/Amenities_Agreement_LATEST_GST_MetroClause-2-September-2022.pdf'
                      ]);
                    },
                    child: itemDrawer(
                        "assets/agreement.png", "Amenities Agreement")),
                InkWell(
                    onTap: () {
                      Get.to(AgreementPdfScreen(), arguments: [
                        'assets/Leave_License.pdf',
                        "Leaves & License Agreement",
                        'https://wellness-uat.kanishkatech.com/wellness/assets/Leave_License_Agreement_LATEST_GST_Clause-2-September-2022.pdf'
                      ]);
                    },
                    child: itemDrawer(
                        "assets/license.png", "Leaves & License Agreement")),
                // InkWell(
                //     onTap: () {
                //       Get.to(TrainingVideoScreen(), arguments: 'analyser');
                //     },
                //     child: itemDrawer("assets/training.png", "Training Video")),
                InkWell(
                    onTap: () {
                      // print(lists);
                      createTicketContactAPi(lists.elementAt(2), '',
                          lists.elementAt(3), lists.elementAt(4));
                    },
                    child: itemDrawer("assets/ticket.png", "Tickets")),
                SizedBox(
                  height: 3.0,
                )
              ],
            ),
          ),
//
        ],
      ),
    ));
  }

  createTicketContactAPi(
    String firstname,
    String lastname,
    String email,
    String password,
  ) async {
    /* CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data'
    );*/
    var response = await FormServices.createContact(
        firstname, lastname, email, password, 'on', '5', 'ticket_emails');
    var responseResult = CreateContantResponseModel();
    if (response == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Server Problem")));
    } else {
      var jsonString = response.body;
      var jsonMap = json.decode(jsonString);
      responseResult = CreateContantResponseModel.fromJson(jsonMap);
      await UserPreferences.setTicketUserId(responseResult.id??"0");
      Get.to(
        TicketListScreen(),
        arguments: [responseResult.id],
      );
      // print(responseResult.id);
      // print(responseResult);
    }
  }

  Widget itemDrawer(String icon, String txt) {
    return Padding(
      padding: const EdgeInsets.only(top: 30.0, left: 20.0),
      child: Row(
        children: <Widget>[
          Image.asset(
            icon,
            height: 20,
            width: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(
                  txt,
                  style: TextStyle(color: Colors.white70, fontSize: 15.5),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "WF LEAD APP",
        style: TextStyle(
          /* shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w800,
          fontSize: 18.0,
        ),
      ),
      actions: [
        InkWell(
            onTap: () {
              syncAllLocation();
            },
            child: Icon(Icons.sync)),
        SizedBox(
          width: 20.0,
        ),
        InkWell(
            onTap: () {
              refresh();
            },
            child: Icon(Icons.refresh)),
        SizedBox(
          width: 20.0,
        ),
        InkWell(
            onTap: () {
              CoolAlert.show(
                context: context,
                type: CoolAlertType.confirm,
                backgroundColor: Colors.blueAccent.withAlpha((0.1 * 255).round()),
                confirmBtnColor: Colors.blueAccent,
                text: "Do you want to logout",
                confirmBtnText: "Yes",
                onConfirmBtnTap: () async {
                  logInStatus.$ = false;

                  final locationStatusBox = Boxes.getLocationStatus();
                  final locationDetailBox = Boxes.getLocationDetails();
                  final scheduleMeetingBox = Boxes.getScheduleMeeting();
                  final userDetailBox = Boxes.getDetails();
                  final locationForm1Box = Boxes.getForm1();
                  final locationForm2Box = Boxes.getLocationForm2();
                  final verifierResponseBox = Boxes.getVerifierResponse();
                  final brokerSurveyBox = Boxes.getBrokerSurveyDetails();
                  final analyserSurveyBox = Boxes.getAnalyserSurveyDetails();

                  final userLocationBox = Boxes.getUserLocation();
                  await locationStatusBox.clear();
                  await locationDetailBox.clear();
                  await scheduleMeetingBox.clear();
                  await userDetailBox.clear();
                  await locationForm1Box.clear();
                  await locationForm2Box.clear();
                  await verifierResponseBox.clear();
                  await brokerSurveyBox.clear();
                  await analyserSurveyBox.clear();
                  await userLocationBox.clear();
                  await UserPreferences.setLoginStatus(false);
                  Get.offAll(SignIn());
                },
                cancelBtnText: "No",
              );
              // showAlertDialog(context);
            },
            child: Icon(Icons.logout)),
        SizedBox(
          width: 10.0,
        ),
      ],
      // automaticallyImplyLeading: false,
    );
  }

  buildDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () => Future.value(false),
          child: Dialog(
            child: Container(
                height: 100,
                color: Colors.white70,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: 15.0, left: 20.0, right: 15.0),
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
                                  'Syncing your Location',
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                              Text(
                                'Please Wait...',
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )),
          ),
        );
      },
    );
  }

  void syncAllLocation() async {
    // buildDialog(context);
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Syncing Data',
        title: "Please Wait....");
    var response =
        await FormServices.getAllLocation(lists[0], lists[1], "", "1", "");
    const int chunkSize = 800; // Safe size to avoid truncation
    for (int i = 0; i < (response?.body.length??0) ; i += chunkSize) {
      debugPrint(response?.body.substring(
        i,
        i + chunkSize > (response.body.length??0) ? response.body.length : i + chunkSize,
      ));
    }
    storeData(response);
  }

  refresh() async {
    selectCity = "";
    selectCountry = "";
    countriesSelected.text = "";
    citiesSelected.text = "";
    fromTo = "From To Location";
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Refreshing Data',
        title: "Please Wait....");
    await setCounting();
    setState(() {});
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Data Refreshed")));
  }

  void showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 200,
            decoration: boxDecoration(10.0),
            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 15.0,
                  ),
                  Text(
                    "Log Out",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0),
                  ),
                  Divider(
                    thickness: 2.0,
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  Text(
                    "Are you sure that you want to Log Out?",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17.0),
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 100.0,
                          height: 40.0,
                          color: Colors.red,
                          child: Center(
                              child: Text(
                            "Cancel",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          )),
                        ),
                      ),
                      SizedBox(
                        width: 10.0,
                      ),
                      InkWell(
                        onTap: () async {
                          logInStatus.$ = false;
                          final locationStatusDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .locationStatusDao;
                          final locationDetailsDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .locationDetailsDao;
                          final analyserSurveyDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .analyserSurveyDao;
                          final brokerSurveyDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .brokerSurveyDao;
                          final locationForm1Dao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .locationForm1ResponseDao;
                          final locationForm2Dao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .locationForm2ResponseDao;
                          final scheduleMeetingDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .scheduleMeetingDao;
                          final userDetailsDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .userDetailsDao;
                          final userLocationDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .userLocationsDao;
                          final verifierResponseDao =
                              Provider.of<AppDatabase>(context, listen: false)
                                  .verifierResponseDao;

                          await locationStatusDao.deleteAll();
                          await locationDetailsDao.deleteAll();
                          await analyserSurveyDao.deleteAll();
                          await brokerSurveyDao.deleteAll();
                          await locationForm1Dao.deleteAll();
                          await locationForm2Dao.deleteAll();
                          await scheduleMeetingDao.deleteAll();
                          await userLocationDao.deleteAll();
                          await userDetailsDao.deleteAll();
                          await verifierResponseDao.deleteAll();
                          await UserPreferences.setLoginStatus(false);
                          Navigator.popAndPushNamed(context, SignIn.routeName);
                        },
                        child: Container(
                          width: 100.0,
                          height: 40.0,
                          color: Colors.green,
                          child: Center(
                              child: Text(
                            "Yes",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          )),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
