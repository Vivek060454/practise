import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';

class LocationStatusHiveDao {
  final locationStatusBox = Boxes.getLocationStatus();


  List<LocationStatusHiveModel> getAllLocationStatus() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      list.add(model);
    }
    return list;
  }


  List<LocationStatusHiveModel> getSelectedLocationStatus(String id) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (model.lId ==id ) {
        list.add(model);
      }
    }
    return list;
  }


  List<LocationStatusHiveModel> getAllSelectedLocationStatus() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (model.lStage != "1" && model.lStage != "7" && model.lStage != "9") {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getAllSelectedLocationStatusRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage != "1" && model.lStage != "7" && model.lStage != "9") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getApprovedLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (model.lStage == "5" ||
          model.lStage == "6" ||
          model.lStage == "10" ||
          model.lStage == "11" ||
          model.lStage == "13" ||
          model.lHotColdMaybe == "1") {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getApprovedLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "5" ||
              model.lStage == "6" ||
              model.lStage == "10" ||
              model.lStage == "11" ||
              model.lStage == "13" ||
              model.lHotColdMaybe == "1") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getRejectedLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "1" ||
          model.lStage == "7" ||
          model.lStage == "9" ||
          model.lHotColdMaybe == "2")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getRejectedLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "1" ||
              model.lStage == "7" ||
              model.lStage == "9" ||
              model.lHotColdMaybe == "2") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getNewSelectedLocationStatus() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "0")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getNewSelectedLocationStatusRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "0") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationForAnalyser(String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") && model.lAnalyser == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationRegionWiseForAnalyser(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationForAnalyser2_1(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationRegionWiseForAnalyser2_1(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationForAnalyser2_2(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationRegionWiseForAnalyser2_2(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationForAnalyser2_3(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpComingLocationRegionWiseForAnalyser2_3(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForAnalyser(String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") && model.lAnalyser == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForAnalyser(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForAnalyser2_1(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForAnalyser2_1(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForAnalyser2_2(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForAnalyser2_2(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForAnalyser2_3(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") && model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForAnalyser2_3(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.rId == region &&
          model.srId == subRegion &&
          model.lAnalyser != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getRejectedLocationForAnalyser() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "2" ||
          model.lStage == "1" ||
          model.lStage == "7" ||
          model.lStage == "9")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getRejectedLocationRegionWiseForAnalyser(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "2" ||
              model.lStage == "1" ||
              model.lStage == "7" ||
              model.lStage == "9") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getApprovedLocationForAnalyser() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "1" ||
          model.lStage == "5" ||
          model.lStage == "6" ||
          model.lStage == "10" ||
          model.lStage == "11" ||
          model.lStage == "13")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getApprovedLocationRegionWiseForAnalyser(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "1" ||
              model.lStage == "5" ||
              model.lStage == "6" ||
              model.lStage == "10" ||
              model.lStage == "11" ||
              model.lStage == "13") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getAllSelectedLocationStatusByName(
      String name) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage != "1" || model.lStage != "7" || model.lStage != "9") &&
          model.lName == name) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getNewLocationForVerifier() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "5")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getNewLocationRegionWiseForVerifier(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "5") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationForVerifier(String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") && model.lVerifier == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationRegionWiseForVerifier(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") &&
          model.lVerifier == userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationForAdminVerifier(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "10") && model.lVerifier == userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationRegionWiseForAdminVerifier(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "10") &&
          model.lVerifier == userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationForVerifier2_1(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationRegionWiseForVerifier2_1(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationForVerifier2_2(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationRegionWiseForVerifier2_2(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationForVerifier2_3(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getUpcomingLocationRegionWiseForVerifier2_3(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForVerifier2_1(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForVerifier2_1(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "2") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForVerifier2_2(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForVerifier2_2(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "6") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationForVerifier2_3(
      String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") && model.lVerifier != userId) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getPendingLocationRegionWiseForVerifier2_3(
      String region, String subRegion, String userId) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "4") &&
          model.lVerifier != userId &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getHotLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "1")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getColdLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "2")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getHotLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "1") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getColdLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "2") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getMayBeLocation() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "3")) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getMayBeLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lHotColdMaybe == "3") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getLocationApproved() {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "13" && model.lApprover == null)) {
        list.add(model);
      }
    }
    return list;
  }

  List<LocationStatusHiveModel> getApproverApprovedLocationRegionWise(
      String region, String subRegion) {
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if ((model.lStage == "13") &&
          model.rId == region &&
          model.srId == subRegion) {
        list.add(model);
      }
    }
    return list;
  }


   List<LocationStatusHiveModel> getUPLocationApproveRegionWiseBasedOnStage(String regionId, String subRegionId,
      String stage, String lApprove) {
     List<LocationStatusHiveModel> list = [];
     for (var model in locationStatusBox.values) {
       if ((model.lStage == stage && model.lApprover == lApprove ) &&
           model.rId == regionId &&
           model.srId == subRegionId) {
         list.add(model);
       }
     }
     return list;
  }

   List<LocationStatusHiveModel> getUPLocationApproveBasedOnStage(String stage, String lApprove) {

     List<LocationStatusHiveModel> list = [];
     for (var model in locationStatusBox.values) {
       if ((model.lStage == stage && model.lApprover == lApprove )) {
         list.add(model);
       }
     }
     return list;
  }

  List<LocationStatusHiveModel> getSortRejectedRegionWise(String region, String subRegion){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "2") ||
              (model.lStage == "1" || model.lStage == "7" || model.lStage == "9")
      ) &&
          model.rId == region && model.srId == subRegion
      ){
        list.add(model);
      }
    }

    return list;
  }

  List<LocationStatusHiveModel> getSortRejected(){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "2") ||
              (model.lStage == "1" || model.lStage == "7" || model.lStage == "9")
      )){
        list.add(model);
      }
    }

    return list;
  }

  List<LocationStatusHiveModel> getSortApprovedRegionWise(String region, String subRegion){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "1") || (model.lStage == "5")
      ) &&
          model.rId == region && model.srId == subRegion
      ){
        list.add(model);
      }
    }

    return list;
  }

  List<LocationStatusHiveModel> getSortApproved(){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "1") || (model.lStage == "5")
      )){
        list.add(model);
      }
    }

    return list;
  }

  List<LocationStatusHiveModel> getSortPendingRegionWise(String region, String subRegion){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "3") ||
              (
                  model.lStage == "0" || model.lStage == "2" || model.lStage == "3" ||
                  model.lStage == "4" || model.lStage == "6" || model.lStage == "10" ||
                  model.lStage == "11" || model.lStage == "12" || model.lStage == "13" ||
                  model.lStage == "14"
              )
      ) &&
          model.rId == region && model.srId == subRegion
      ){
        list.add(model);
      }
    }

    return list;
  }

  List<LocationStatusHiveModel> getSortPending(){
    List<LocationStatusHiveModel> list = [];
    for (var model in locationStatusBox.values) {
      if (
      (
          (model.lHotColdMaybe == "3") ||
              (
                  model.lStage == "0" || model.lStage == "2" || model.lStage == "3" ||
                      model.lStage == "4" || model.lStage == "6" || model.lStage == "10" ||
                      model.lStage == "11" || model.lStage == "12" || model.lStage == "13" ||
                      model.lStage == "14"
              )
      )){
        list.add(model);
      }
    }

    return list;
  }



}
