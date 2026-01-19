import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/LocationDetailsDB/location_details.dart';
part "location_details_dao.g.dart";

@UseDao(tables: [LocationDetailModels])
class LocationDetailsDao extends DatabaseAccessor<AppDatabase>
    with _$LocationDetailsDaoMixin {
  final AppDatabase db;

  LocationDetailsDao(this.db) : super(db);

  Future<List<LocationDetailModel>> getAllLocationDetails() =>
      select(locationDetailModels).get();
  Stream<List<LocationDetailModel>> watchAllLocationDetails() =>
      select(locationDetailModels).watch();
  Future insertLocationDetails(LocationDetailModel locationDetailModel) =>
      into(locationDetailModels)
          .insert(locationDetailModel, mode: InsertMode.insertOrReplace);
  Future updateLocationDetails(LocationDetailModel locationDetailModel) =>
      update(locationDetailModels).replace(locationDetailModel);
  Future deleteLocationDetails(LocationDetailModel locationDetailModel) =>
      delete(locationDetailModels).delete(locationDetailModel);

  Future getUpdatedLocation(String id, LocationDetailModel model) {
    return (update(locationDetailModels)..where((t) => t.lId.equals(id)))
        .replace(model);
  }

  Future deleteAll() {
    return (delete(locationDetailModels).go());
  }

  Future<List<LocationDetailModel>> getSelectedLocationDetail(String id) {
    return (select(locationDetailModels)..where((t) => t.lId.equals(id))).get();
  }
}
