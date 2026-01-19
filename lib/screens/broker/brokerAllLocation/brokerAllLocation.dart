import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/Hive/HiveDao/user_details_hive_dao.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/screens/broker/brokerLocationTap/locationTapDetails.dart';
import '../../../Hive/HiveDao/location_details_hive_dao.dart';
import '../../../Hive/HiveDao/location_form1_hive_dao.dart';
import '../../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../../Hive/HiveDao/schedule_meeting_hive_dao.dart';
import '../../../Hive/HiveDao/user_location_hive_dao.dart';
import '../../../Hive/hiveModel/location_details_hive_model.dart';
import '../../../Hive/hiveModel/location_status_hive_model.dart';
import '../../../Hive/hiveModel/user_details_hive_model.dart';
import '../../../Hive/hiveModel/user_location_hive_model.dart';

class BrokerAllLocation extends StatefulWidget {
  const BrokerAllLocation({Key? key}) : super(key: key);

  @override
  _BrokerAllLocationState createState() => _BrokerAllLocationState();
}

class _BrokerAllLocationState extends State<BrokerAllLocation> {
  String showDetails = Get.arguments[0]??"";
  String region = Get.arguments[1]??"";
  String subRegion = Get.arguments[2]??"";
  List<LocationStatusHiveModel> allLocationStatusList = [];
  List<LocationStatusHiveModel> allLocationWaitingList = [];
  List<LocationStatusHiveModel> temp = [];
  List<LocationStatusHiveModel> count = [];
  List<LocationStatusHiveModel> count2 = [];
  List<LocationStatusHiveModel> count3 = [];
  List<LocationDetailsHiveModel> allLocationDetailList = [];
  List<UserDetailsHiveModel> allUserDetailsList = [];
  LocationDetailsHiveDao? locationDetailsHiveDao;
  UserDetailsHiveDao? userDetailsHiveDao;
  LocationForm1HiveDao? form1HiveDao;
  List<String> finalList = [];
  List<String> list = Get.arguments[4]??[];
  List<UserLocationHiveModel> userLocationHiveModelList = [];
  int rejectedLocation = 0;
  String cameFromMain = Get.arguments[3]??"";
  String? appro;
  String? pend ;
  String? rejc;
  String? total;
  bool dialog = false;
  final locationStatusHiveDao = LocationStatusHiveDao();
  Widget appBarTitle = new Text(
    "WF LEAD APP",
    style: TextStyle(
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
    ),
  );
  Icon actionIcon = new Icon(Icons.search);
  TextEditingController searchController = TextEditingController();
  ScheduleMeetingHiveDao? scheduleMeetingHiveDao;
  bool noDetails = false;
  bool isLoading=false;

  @override
  void initState() {
    isLoading = true;
    locationDetailsHiveDao = LocationDetailsHiveDao();
    userDetailsHiveDao = UserDetailsHiveDao();
    scheduleMeetingHiveDao = ScheduleMeetingHiveDao();
    form1HiveDao = LocationForm1HiveDao();
    Future.delayed(Duration.zero, () async{
      fetchDetails();
    });
    super.initState();
  }


  fetchDetails() async{
    dialog = true;
    CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data'
    );
    //checkResponse();
    fetchAllLocationStatus();
    // if(cameFromMain == "Broker"){
    //   //var response = await form1services.getAllLocation(list[0], list[1], "", "1", "");
    //   checkResponse();
    // }else if(cameFromMain == "Analyser"){
    //   //var response = await form1services.getAllLocation(list[0], list[1], "", "1", "");
    //   checkResponse();
    // }else if(cameFromMain == "Verifier"){
    //   //var response = await form1services.getAllLocation(list[0], list[1], "", "1", "");
    //   checkResponse();
    // }else if(cameFromMain == "Approver"){
    //   //var response = await form1services.getAllLocation(list[0], list[1], "", "1", "");
    //   checkResponse();
    // }
  }

  void fetchAllLocationStatus() async {
    allLocationStatusList.clear();

    if (region != "" && subRegion != "") {
      final userLocationHiveDao = UserLocationHiveDao();
      userLocationHiveModelList = userLocationHiveDao.getAllLocationsRegionWise(
          region, subRegion);
    }

    var allLocation;
    var allLocationDetails = locationDetailsHiveDao?.getAllLocationDetails();
    var allUserDetails = userDetailsHiveDao?.getAllUserDetails();

    allLocationDetailList = allLocationDetails ??[];
    allUserDetailsList = allUserDetails??[];

    if (cameFromMain == "Broker") {
      if (showDetails == "All Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao
              .getAllSelectedLocationStatusRegionWise(
            userLocationHiveModelList[0].rId??"0",
            userLocationHiveModelList[0].srId??"0",
          );
          total = allLocation.length.toString();
          appro = locationStatusHiveDao.getSortApprovedRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??"0").length.toString();
          pend = locationStatusHiveDao.getSortPendingRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??")").length.toString();
          rejc = locationStatusHiveDao.getSortRejectedRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??"0").length.toString();
        } else {
          allLocation = locationStatusHiveDao.getAllSelectedLocationStatus();
          total = allLocation.length.toString();

          appro = locationStatusHiveDao.getSortApproved().length.toString();
          pend = locationStatusHiveDao.getSortPending().length.toString();
          rejc = locationStatusHiveDao.getSortRejected().length.toString();
        }
        allLocationStatusList = allLocation;
      }
      else if (showDetails == "App Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getApprovedLocationRegionWise(
              userLocationHiveModelList[0].rId??"0",
              userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation = locationStatusHiveDao.getApprovedLocation();
        }
        allLocationStatusList = allLocation;
      }
      else if (showDetails == "Rej Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getRejectedLocationRegionWise(
              userLocationHiveModelList[0].rId??"0",
              userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation = locationStatusHiveDao.getRejectedLocation();
        }
        rejectedLocation = 1;
        allLocationStatusList = allLocation;
      }
      else if (showDetails == "Pen Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getPendingLocationRegionWise(
              userLocationHiveModelList[0].rId??"0",
              userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation = locationStatusHiveDao.getPendingLocation();
        }
        allLocationStatusList = allLocation;
      } else {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getUpComingLocationRegionWise(
              userLocationHiveModelList[0].rId??"0",
              userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation = locationStatusHiveDao.getUpComingLocation();
        }
        allLocationStatusList = allLocation;
      }
    }
    else if (cameFromMain == "Analyser") {
      if (showDetails == "All Location") {
        if (region != "" && subRegion != "") {
          allLocation =
             locationStatusHiveDao.getAllSelectedLocationStatusRegionWise(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0");
          total = allLocation.length.toString();

          appro = locationStatusHiveDao.getSortApprovedRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??"0").length.toString();
          pend = locationStatusHiveDao.getSortPendingRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??"0").length.toString();
          rejc = locationStatusHiveDao.getSortRejectedRegionWise(userLocationHiveModelList[0].rId??"0", userLocationHiveModelList[0].srId??"0").length.toString();
        } else {
          allLocation = locationStatusHiveDao.getAllSelectedLocationStatus();
          total = allLocation.length.toString();

          appro = locationStatusHiveDao.getSortApproved().length.toString();
          pend = locationStatusHiveDao.getSortPending().length.toString();
          rejc = locationStatusHiveDao.getSortRejected().length.toString();
        }
        allLocationStatusList = allLocation;
      } else if (showDetails == "App Location") {
        if (region != "" && subRegion != "") {
          allLocation =
               locationStatusHiveDao.getApprovedLocationRegionWiseForAnalyser(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation =
              locationStatusHiveDao.getApprovedLocationForAnalyser();
        }
        allLocationStatusList = allLocation;
      } else if (showDetails == "Rej Location") {
        if (region != "" && subRegion != "") {
          allLocation =
             locationStatusHiveDao.getRejectedLocationRegionWiseForAnalyser(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation =
             locationStatusHiveDao.getRejectedLocationForAnalyser();
        }
        rejectedLocation = 1;
        allLocationStatusList = allLocation;
      } else if (showDetails == "Pen Location") {
        if (region != "" && subRegion != "") {
          allLocation =
             locationStatusHiveDao.getPendingLocationRegionWiseForAnalyser(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
            // allLocationStatusFilterList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForAnalyser2_1(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =  locationStatusHiveDao
              .getPendingLocationRegionWiseForAnalyser2_2(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =  locationStatusHiveDao
              .getPendingLocationRegionWiseForAnalyser2_3(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
        else {
          allLocation =
              locationStatusHiveDao.getPendingLocationForAnalyser(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation =
               locationStatusHiveDao.getPendingLocationForAnalyser2_1(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
             locationStatusHiveDao.getPendingLocationForAnalyser2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
              locationStatusHiveDao.getPendingLocationForAnalyser2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      } else if (showDetails == "New Location") {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getNewSelectedLocationStatusRegionWise(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0");
        } else {
          allLocation = locationStatusHiveDao.getNewSelectedLocationStatus();
        }
        allLocationStatusList = allLocation;
      } else {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getUpComingLocationRegionWiseForAnalyser(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationRegionWiseForAnalyser2_1(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationRegionWiseForAnalyser2_2(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationRegionWiseForAnalyser2_3(
                  userLocationHiveModelList[0].rId??"0",
                  userLocationHiveModelList[0].srId??"0",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        } else {
          allLocation =
               locationStatusHiveDao.getUpComingLocationForAnalyser(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationForAnalyser2_1(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationForAnalyser2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpComingLocationForAnalyser2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"0", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      }
    }
    else if (cameFromMain == "Verifier") {
      if (showDetails == "All Location") {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getAllSelectedLocationStatusRegionWise(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"");
          total = allLocation.length.toString();

          appro = locationStatusHiveDao.getSortApprovedRegionWise(userLocationHiveModelList[0].rId??"", userLocationHiveModelList[0].srId??"").length.toString();
          pend = locationStatusHiveDao.getSortPendingRegionWise(userLocationHiveModelList[0].rId??"", userLocationHiveModelList[0].srId??"").length.toString();
          rejc = locationStatusHiveDao.getSortRejectedRegionWise(userLocationHiveModelList[0].rId??"", userLocationHiveModelList[0].srId??"").length.toString();
        } else {
          allLocation = locationStatusHiveDao.getAllSelectedLocationStatus();
          total = allLocation.length.toString();

          appro = locationStatusHiveDao.getSortApproved().length.toString();
          pend = locationStatusHiveDao.getSortPending().length.toString();
          rejc = locationStatusHiveDao.getSortRejected().length.toString();
        }
        allLocationStatusList = allLocation;
      } else if (showDetails == "App Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getHotLocationRegionWise(
              userLocationHiveModelList[0].rId??"",
              userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getHotLocation();
        }
        allLocationStatusList = allLocation;
      } else if (showDetails == "Rej Location") {
        if (region != "" && subRegion != "") {
          allLocation =  locationStatusHiveDao.getColdLocationRegionWise(
              userLocationHiveModelList[0].rId??"",
              userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getColdLocation();
        }
        rejectedLocation = 1;
        allLocationStatusList = allLocation;
      } else if (showDetails == "Pen Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_1(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId ??"",
                  list[0]);

          // for (int i = 0; i < allLocation.length; i++) {
          //   allLocationStatusList.add(allLocation[i]);
          //   // allLocationStatusFilterList.add(allLocation[i]);
          // }

          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_2(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_3(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        } else {
          allLocation =
              locationStatusHiveDao.getPendingLocationForVerifier2_1(list[0]);

          // for (int i = 0; i < allLocation.length; i++) {
          //   allLocationStatusList.add(allLocation[i]);
          //   allLocationStatusFilterList.add(allLocation[i]);
          // }

          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
              locationStatusHiveDao.getPendingLocationForVerifier2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
              locationStatusHiveDao.getPendingLocationForVerifier2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      } else if (showDetails == "New Location") {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getNewLocationRegionWiseForVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getNewLocationForVerifier();
        }
        allLocationStatusList = allLocation;
      } else if(showDetails == "Up Location"){
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getUpcomingLocationRegionWiseForVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForAdminVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_1(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_2(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_3(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        } else {
          allLocation =
             locationStatusHiveDao.getUpcomingLocationForVerifier(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForAdminVerifier(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForVerifier2_1(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =  locationStatusHiveDao
              .getUpcomingLocationForVerifier2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForVerifier2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      }
    }
    else if (cameFromMain == "Approver") {
      if (showDetails == "Location") {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getApproverApprovedLocationRegionWise(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"");
        } else {
          allLocation =  locationStatusHiveDao.getLocationApproved();
        }
        print(allLocation);
        allLocationStatusList = allLocation;
      } else if (showDetails == "Appr Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getHotLocationRegionWise(
              userLocationHiveModelList[0].rId??"",
              userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getHotLocation();
        }
        allLocationStatusList = allLocation;
      } else if (showDetails == "Rej Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getColdLocationRegionWise(
              userLocationHiveModelList[0].rId??"",
              userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getColdLocation();
        }
        rejectedLocation = 1;
        allLocationStatusList = allLocation;
      } else if (showDetails == "Maybe Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao.getMayBeLocationRegionWise(
              userLocationHiveModelList[0].rId??"",
              userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getMayBeLocation();
        }
        rejectedLocation = 1;
        allLocationStatusList = allLocation;
      } else if (showDetails == "Mabe Location") {
        if (region != "" && subRegion != "") {
          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_1(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);

          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_2(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =  locationStatusHiveDao
              .getPendingLocationRegionWiseForVerifier2_3(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        } else {
          allLocation =
              locationStatusHiveDao.getPendingLocationForVerifier2_1(list[0]);

          // for (int i = 0; i < allLocation.length; i++) {
          //   allLocationStatusList.add(allLocation[i]);
          //   allLocationStatusFilterList.add(allLocation[i]);
          // }

          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
               locationStatusHiveDao.getPendingLocationForVerifier2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation =
              locationStatusHiveDao.getPendingLocationForVerifier2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataPending(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      } else if (showDetails == "New Location") {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getNewLocationRegionWiseForVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"");
        } else {
          allLocation = locationStatusHiveDao.getNewLocationForVerifier();
        }
        allLocationStatusList = allLocation;
      } else {
        if (region != "" && subRegion != "") {
          allLocation =
              locationStatusHiveDao.getUpcomingLocationRegionWiseForVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForAdminVerifier(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_1(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_2(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationRegionWiseForVerifier2_3(
                  userLocationHiveModelList[0].rId??"",
                  userLocationHiveModelList[0].srId??"",
                  list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        } else {
          allLocation =
              locationStatusHiveDao.getUpcomingLocationForVerifier(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForAdminVerifier(list[0]);

          for (int i = 0; i < allLocation.length; i++) {
            allLocationStatusList.add(allLocation[i]);
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForVerifier2_1(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForVerifier2_2(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting = scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage6LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }

          allLocation = locationStatusHiveDao
              .getUpcomingLocationForVerifier2_3(list[0]);
          if (allLocation.length > 0) {
            temp = allLocation;
            for (int i = 0; i < temp.length; i++) {
              var scheduleMeeting =  scheduleMeetingHiveDao?.getDataUpcoming(
                  temp[i].lStage2LsId??"", list[0]);
              if (scheduleMeeting != null) {
                allLocationStatusList.add(temp[i]);
              }
            }
          }
        }
      }
    }

    isLoading = false;
    if (allLocationStatusList.length <= 0) {
      noDetails = true;
    }
    if(dialog) Get.back();
    dialog = false;
    allLocationWaitingList = allLocationStatusList;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: buildAppBar(),
            body: Container(
              width: MediaQuery.of(context).size.width * 1,
              height: MediaQuery.of(context).size.height * 1,
              child: !isLoading
                  ? !noDetails
                      ? SingleChildScrollView(child: buildScreen())
                      : Center(
                          child: Text('No Details Available'),
                        )
                  : Center(
                      child: CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 2,
                      ),
                    ),
            )));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: appBarTitle,
      actions: [
        Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: IconButton(
              icon: actionIcon,
              onPressed: () {
                setState(() {
                  if (this.actionIcon.icon == Icons.search) {
                    this.actionIcon = new Icon(Icons.close);
                    this.appBarTitle = new TextField(
                      style: new TextStyle(
                        color: Colors.white,
                      ),
                      onSubmitted: (value) {
                        displayLocationByName(searchController.text);
                      },
                      onChanged: (value){
                        displayLocationByName(searchController.text);
                      },
                      controller: searchController,
                      decoration: new InputDecoration(
                          prefixIcon:
                              new Icon(Icons.search, color: Colors.white),
                          hintText: "Search by Location Name",
                          hintStyle: new TextStyle(color: Colors.white)),
                    );
                  } else {
                    this.actionIcon = new Icon(Icons.search);
                    this.appBarTitle = new Text(
                      "WF LEAD APP",
                      style: TextStyle(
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
                      ),
                    );
                    allLocationStatusList = allLocationWaitingList;
                  }
                });
              },
            ))
      ],
    );
  }

  displayLocationByName(String name) {
    if(name == ""){
      allLocationStatusList = allLocationWaitingList;
    }else{
      List<LocationStatusHiveModel> location = [];
      for (int i = 0; i < allLocationWaitingList.length; i++) {
        if ((allLocationWaitingList[i].lName??"").toLowerCase().startsWith(name.toLowerCase())) {
          location.add(allLocationWaitingList[i]);
        }
      }
      allLocationStatusList = location;
    }
    setState(() {});
  }

  Widget buildScreen() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(5.0, 0, 5.0, 0),
          child: showDetails == "All Location"
              ?
              buildCount()
              : Container(),
        ),
        SizedBox(
          height: 5.0,
        ),
        buildMainView(),
        SizedBox(
          height: 5,
        ),
      ],
    );
  }

  buildCount() {
    return Padding(
      padding: const EdgeInsets.only(
          left: 20.0, right: 20.0, top: 10.0, bottom: 30.0),
      child: Container(
        height: 73.0,
        width: double.infinity,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12.withOpacity(0.1),
                  blurRadius: 10.0,
                  spreadRadius: 4.0)
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            GestureDetector(
              onTap: (){
                if(region != "" && subRegion != ""){
                 allLocationStatusList = locationStatusHiveDao.getAllSelectedLocationStatusRegionWise(
                      userLocationHiveModelList[0].rId??"",
                      userLocationHiveModelList[0].srId??"");
                }else{
                  allLocationStatusList = locationStatusHiveDao.getAllSelectedLocationStatus(
                     );
                }
                setState(() {

                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 40.0,
                    width: 40.0,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50.0)),
                        color: Color(0xFFFAF9FC)),
                    child: Center(
                        child: Text(total??"",
                            style: TextStyle(
                                color: Colors.black87,
                                fontFamily: "Popins",
                                fontWeight: FontWeight.w600))),
                  ),
                  SizedBox(
                    height: 7.0,
                  ),
                  Text("Total",
                      style: TextStyle(
                          color: Colors.black87,
                          fontFamily: "Popins",
                          fontWeight: FontWeight.w600))
                ],
              ),
            ),
            GestureDetector(
              onTap: (){
                if(region != "" && subRegion != ""){
               allLocationStatusList = locationStatusHiveDao
                   .getSortApprovedRegionWise(userLocationHiveModelList[0].rId??"",
                   userLocationHiveModelList[0].srId??"");
                }else{
                  allLocationStatusList = locationStatusHiveDao
                      .getSortApproved();
                }
                setState(() {

                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 47.0,
                    width: 47.0,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50.0)),
                        color: Color(0xFFFAF9FC)),
                    child: Center(
                      child: Text(appro??"",
                          style: TextStyle(
                              color: Colors.black87,
                              fontFamily: "Popins",
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                  SizedBox(
                    height: 7.0,
                  ),
                  Text("Acc",
                      style: TextStyle(
                          color: Colors.black87,
                          fontFamily: "Popins",
                          fontWeight: FontWeight.w600))
                ],
              ),
            ),
            GestureDetector(
              onTap: (){
                if(region != "" && subRegion != ""){
                  allLocationStatusList = locationStatusHiveDao
                      .getSortPendingRegionWise(userLocationHiveModelList[0].rId??"",
                      userLocationHiveModelList[0].srId??"");
                }else{
                  allLocationStatusList = locationStatusHiveDao
                      .getSortPending();
                }
                setState(() {

                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 47.0,
                    width: 47.0,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50.0)),
                        color: Color(0xFFFAF9FC)),
                    child: Center(
                        child: Text(pend??"",
                            style: TextStyle(
                                color: Colors.black87,
                                fontFamily: "Popins",
                                fontWeight: FontWeight.w600))),
                  ),
                  SizedBox(
                    height: 7.0,
                  ),
                  Text("Pen",
                      style: TextStyle(
                          color: Colors.black87,
                          fontFamily: "Popins",
                          fontWeight: FontWeight.w600))
                ],
              ),
            ),
            GestureDetector(
              onTap: (){
                if(region != "" && subRegion != ""){
                  allLocationStatusList = locationStatusHiveDao
                      .getSortRejectedRegionWise(userLocationHiveModelList[0].rId??"",
                      userLocationHiveModelList[0].srId??"");
                }else{
                  allLocationStatusList = locationStatusHiveDao
                      .getSortRejected();
                }
                setState(() {

                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 47.0,
                    width: 47.0,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50.0)),
                        color: Color(0xFFFAF9FC)),
                    child: Center(
                        child: Text(rejc??"",
                            style: TextStyle(
                                color: Colors.black87,
                                fontFamily: "Popins",
                                fontWeight: FontWeight.w600))),
                  ),
                  SizedBox(
                    height: 7.0,
                  ),
                  Text("Rej",
                      style: TextStyle(
                          color: Colors.black87,
                          fontFamily: "Popins",
                          fontWeight: FontWeight.w600))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMainView() {
    return ListView.builder(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemCount: allLocationStatusList.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () async{
              if (allLocationStatusList[index].lId != null &&
                  allLocationStatusList[index].lCode != null) {
                print('show detail$showDetails');
               bool result = await Get.to(LocationTapDetails(), arguments: [
                  allLocationStatusList[index].lId,
                  allLocationStatusList[index].lCode,
                  rejectedLocation,
                  cameFromMain,
                  showDetails,
                ])?? false;
               if(result){
                 searchController.text ="";
                 fetchDetails();
               } else {
                 searchController.text ="";
                 fetchDetails();
               }
              }
            },
            child: Container(
              margin: EdgeInsets.all(15),
              width: MediaQuery.of(context).size.width * 0.9,
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.6),
                        blurRadius: 10.0,
                        spreadRadius: 4.0)
                  ],
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15.0))),
              //height: 270,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0, top: 5.0),
                    child: Text(
                      allLocationStatusList[index].lCode??"",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.white10.withOpacity(0.4),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.green,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Text(
                      "Location Name:  ${allLocationStatusList[index].lName}",
                      style: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.white.withOpacity(0.4),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.black38,
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w500,
                        fontSize: 15.0,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 7.0, right: 7),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Broker Name:   ",
                          style: TextStyle(
                            shadows: [
                              BoxShadow(
                                  color: Colors.white.withOpacity(0.4),
                                  blurRadius: 10.0,
                                  spreadRadius: 2.0)
                            ],
                            color: Colors.black45,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.0,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            " ${fetchName(allLocationStatusList[index].lCreatedBy??"")}",
                            style: TextStyle(
                              shadows: [
                                BoxShadow(
                                    color: Colors.white.withOpacity(0.4),
                                    blurRadius: 10.0,
                                    spreadRadius: 2.0)
                              ],
                              color: Colors.black45,
                              fontFamily: "Sofia",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      findScore(allLocationStatusList[index].lId??"", index),
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Text(
                          "${allLocationStatusList[index].lCreatedTime}",
                          style: TextStyle(
                            shadows: [
                              BoxShadow(
                                  color: Colors.white.withOpacity(0.4),
                                  blurRadius: 10.0,
                                  spreadRadius: 2.0)
                            ],
                            color: Colors.green,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w500,
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  fillStatus(
                      allLocationStatusList[index].lStage??"",
                      allLocationStatusList[index].lHotColdMaybe??"",
                      allLocationStatusList[index].remark??"",
                      allLocationStatusList[index].remarkAV??""),
                ],
              ),
            ),
          );
        });
  }

  String fetchName(String lCreatedBy) {
    for (int i = 0; i < allUserDetailsList.length; i++) {
      if (allUserDetailsList[i].uId == lCreatedBy) {
        return allUserDetailsList[i].uName??"";
      }
    }
    return "";
  }

  Widget findScore(String lId, int index) {
    String fetch = fetchScore(lId);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
      child: Text(
        "Score:  $fetch %",
        style: TextStyle(fontSize: 15.0, color: Colors.green),
      ),
    );
  }

  String fetchScore(String lId) {
    for (int i = 0; i < allLocationDetailList.length; i++) {
      if (allLocationDetailList[i].lId == lId) {
        return allLocationDetailList[i].lPercentage??"";
      }
    }
    return "";
  }

  Widget fillStatus(
      String lStage, String lHotColdMaybe, String remark, String remarkAV) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          getStatus(lStage, lHotColdMaybe, remark, remarkAV),
          SizedBox(
            height: 10.0,
          ),
        ],
      ),
    );
  }

  getStatus(
      String lStage, String lHotColdMaybe, String remark, String remarkAv) {
    if (lStage == "0") {
      return Text(
        sTAGE_0,
        style: TextStyle(
          shadows: [
            BoxShadow(
                color: Colors.white.withOpacity(0.4),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],
          color: Colors.cyan.shade700,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      );
    } else if (lStage == "1") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.cancel,
                size: 20.0,
                color: Colors.red.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Remark",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Flexible(
                child: Text(
                  remarkAv,
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_1,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "2") {
      return Text(
        sTAGE_2,
        style: TextStyle(
          shadows: [
            BoxShadow(
                color: Colors.white.withOpacity(0.4),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],
          color: Colors.purpleAccent,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      );
    } else if (lStage == "3") {
      return Text(
        sTAGE_3,
        style: TextStyle(
          shadows: [
            BoxShadow(
                color: Colors.white.withOpacity(0.4),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],
          color: Colors.red.shade700,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      );
    } else if (lStage == "4") {
      return Text(
        sTAGE_4,
        style: TextStyle(
          shadows: [
            BoxShadow(
                color: Colors.white.withOpacity(0.4),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],
          color: Colors.brown,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      );
    } else if (lStage == "5") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_5,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.green,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "6") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(width: 10.0),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_6,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.purpleAccent,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "7") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.cancel,
                size: 20.0,
                color: Colors.red.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Flexible(
                child: Text(
                  "Remark",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Flexible(
                child: Text(
                  remarkAv,
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_7,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "8") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Approver",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              lHotColdMaybe == "1"
                  ? Icon(
                      Icons.check_circle,
                      size: 20.0,
                      color: Colors.green.shade700,
                    )
                  : lHotColdMaybe == "2"
                      ? Icon(
                          Icons.cancel,
                          size: 20.0,
                          color: Colors.red.shade700,
                        )
                      : Container()
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Flexible(
                child: Text(
                  "Remark   $remark",
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            lHotColdMaybe == "1"
                ? stageApproved
                : lHotColdMaybe == "2"
                    ? stageRejected
                    : stageMayBe,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.cyan.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
        ],
      );
    } else if (lStage == "9") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.cancel,
                size: 20.0,
                color: Colors.red.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Remark",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Flexible(
                child: Text(
                  remarkAv,
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_9,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "10") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.cancel,
                size: 20.0,
                color: Colors.red.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_10,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "11") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_11,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "12") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_12,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "13") {
      return Column(
        children: [
          Row(
            children: [
              Text(
                "Analyser",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Row(
            children: [
              Text(
                "Verifier",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 15.0,
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Icon(
                Icons.check_circle,
                size: 20.0,
                color: Colors.green.shade700,
              )
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            sTAGE_13,
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.red.shade700,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          )
        ],
      );
    } else if (lStage == "14") {
      return Text(
        sTAGE_14,
        style: TextStyle(
          shadows: [
            BoxShadow(
                color: Colors.white.withOpacity(0.4),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],
          color: Colors.red.shade700,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      );
    } else {
      return Container();
    }
  }
}
