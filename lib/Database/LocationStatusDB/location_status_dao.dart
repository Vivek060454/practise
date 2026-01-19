import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/LocationStatusDB/location_status.dart';
part "location_status_dao.g.dart";

@UseDao(tables: [LocationStatusModels])
class LocationStatusDao extends DatabaseAccessor<AppDatabase>
    with _$LocationStatusDaoMixin {
  final AppDatabase db;

  LocationStatusDao(this.db) : super(db);
//
  Future<List<LocationStatusModel>> getAllLocationStatus() =>
      select(locationStatusModels).get();
  //
  Stream<List<LocationStatusModel>> watchAllLocationStatus() =>
      select(locationStatusModels).watch();
  //
  Future insertLocationStatus(LocationStatusModel locationStatusModel) =>
      into(locationStatusModels)
          .insert(locationStatusModel, mode: InsertMode.insertOrReplace);
  //
  Future updateLocationStatus(LocationStatusModel locationStatusModel) =>
      update(locationStatusModels).replace(locationStatusModel);
  //
  Future deleteLocationStatus(LocationStatusModel locationStatusModel) =>
      delete(locationStatusModels).delete(locationStatusModel);
//
  Future getUpdatedLocation(String id, LocationStatusModel model) {
    return (update(locationStatusModels)..where((t) => t.lId.equals(id)))
        .replace(model);
  }
//
  Future deleteAll() {
    return (delete(locationStatusModels).go());
  }

  Future<List<LocationStatusModel>> getSelectedLocationStatus(String id) {
    return (select(locationStatusModels)..where((t) => t.lId.equals(id))).get();
  }

  Future<List<LocationStatusModel>> getAllSelectedLocationStatus() {
    return (select(locationStatusModels)
          ..where((t) => t.lStage.equals("1").not())
          ..where((t) => t.lStage.equals("7").not())
          ..where((t) => t.lStage.equals("9").not()))
        .get();
  }

  Future<List<LocationStatusModel>> getAllSelectedLocationStatusRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((t) => t.lStage.equals("1").not())
          ..where((t) => t.lStage.equals("7").not())
          ..where((t) => t.lStage.equals("9").not())
          ..where((t) => t.rId.equals(region))
          ..where((t) => t.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getApprovedLocation() {
    return (select(locationStatusModels)
          ..where((t) =>
              t.lHotColdMaybe.equals("1") |
              t.lStage.isIn(["5", "6", "10", "11", "13"])))
        .get();
  }

  Future<List<LocationStatusModel>> getApprovedLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((t) =>
              t.lHotColdMaybe.equals("1") |
              t.lStage.isIn(["5", "6", "10", "11", "13"]))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getRejectedLocation() {
    return (select(locationStatusModels)
          ..where((tbl) =>
              tbl.lHotColdMaybe.equals("2") | tbl.lStage.isIn(["1", "7", "9"])))
        .get();
  }

  Future<List<LocationStatusModel>> getRejectedLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) =>
              tbl.lHotColdMaybe.equals("2") | tbl.lStage.isIn(["1", "7", "9"]))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocation() {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2")))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocation() {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4")))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getNewSelectedLocationStatus() {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("0")))
        .get();
  }

  Future<List<LocationStatusModel>> getNewSelectedLocationStatusRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("0"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationForAnalyser(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.lAnalyser.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationRegionWiseForAnalyser(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationForAnalyser2_1(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationRegionWiseForAnalyser2_1(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationForAnalyser2_2(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationRegionWiseForAnalyser2_2(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationForAnalyser2_3(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpComingLocationRegionWiseForAnalyser2_3(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForAnalyser(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.lAnalyser.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForAnalyser(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForAnalyser2_1(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForAnalyser2_1(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForAnalyser2_2(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForAnalyser2_2(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForAnalyser2_3(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForAnalyser2_3(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lAnalyser.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getRejectedLocationForAnalyser() {
    return (select(locationStatusModels)
          ..where((tbl) =>
              tbl.lHotColdMaybe.equals("2") | tbl.lStage.isIn(["1", "7", "9"])))
        .get();
  }

  Future<List<LocationStatusModel>> getRejectedLocationRegionWiseForAnalyser(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) =>
              tbl.lHotColdMaybe.equals("2") | tbl.lStage.isIn(["1", "7", "9"]))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getApprovedLocationForAnalyser() {
    return (select(locationStatusModels)
          ..where((t) =>
              t.lHotColdMaybe.equals("1") |
              t.lStage.isIn(["5", "6", "10", "11", "13"])))
        .get();
  }

  Future<List<LocationStatusModel>> getApprovedLocationRegionWiseForAnalyser(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((t) =>
              t.lHotColdMaybe.equals("1") |
              t.lStage.isIn(["5", "6", "10", "11", "13"]))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getAllSelectedLocationStatusByName(
      String name) {
    return (select(locationStatusModels)
          ..where((t) => t.lStage.equals("1").not())
          ..where((t) => t.lStage.equals("7").not())
          ..where((t) => t.lStage.equals("9").not())
          ..where((t) => t.lName.equals(name)))
        .get();
  }

  Future<List<LocationStatusModel>> getNewLocationForVerifier() {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("5")))
        .get();
  }

  Future<List<LocationStatusModel>> getNewLocationRegionWiseForVerifier(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("5"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationForVerifier(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.lVerifier.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationRegionWiseForVerifier(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationForAdminVerifier(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("10"))
          ..where((tbl) => tbl.lVerifier.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>>
      getUpcomingLocationRegionWiseForAdminVerifier(
          String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("10"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId)))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationForVerifier2_1(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationRegionWiseForVerifier2_1(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationForVerifier2_2(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationRegionWiseForVerifier2_2(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationForVerifier2_3(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getUpcomingLocationRegionWiseForVerifier2_3(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForVerifier2_1(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForVerifier2_1(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForVerifier2_2(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForVerifier2_2(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("6"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationForVerifier2_3(
      String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getPendingLocationRegionWiseForVerifier2_3(
      String region, String subRegion, String userId) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lStage.equals("4"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion))
          ..where((tbl) => tbl.lVerifier.equals(userId).not()))
        .get();
  }

  Future<List<LocationStatusModel>> getHotLocation() {
    return (select(locationStatusModels)
          ..where((t) => t.lHotColdMaybe.equals("1")))
        .get();
  }

  Future<List<LocationStatusModel>> getColdLocation() {
    return (select(locationStatusModels)
          ..where((t) => t.lHotColdMaybe.equals("2")))
        .get();
  }

  Future<List<LocationStatusModel>> getHotLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lHotColdMaybe.equals("1"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getColdLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lHotColdMaybe.equals("2"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getMayBeLocation() {
    return (select(locationStatusModels)
          ..where((t) => t.lHotColdMaybe.equals("3")))
        .get();
  }

  Future<List<LocationStatusModel>> getMayBeLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
          ..where((tbl) => tbl.lHotColdMaybe.equals("3"))
          ..where((tbl) => tbl.rId.equals(region))
          ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

  Future<List<LocationStatusModel>> getLocationApproved() {
    return (select(locationStatusModels)
      ..where((tbl) => tbl.lStage.equals("13")))
        .get();
  }
  Future<List<LocationStatusModel>> getApproverApprovedLocationRegionWise(
      String region, String subRegion) {
    return (select(locationStatusModels)
      ..where((tbl) => tbl.lStage.equals("13"))
      ..where((tbl) => tbl.rId.equals(region))
      ..where((tbl) => tbl.srId.equals(subRegion)))
        .get();
  }

}
