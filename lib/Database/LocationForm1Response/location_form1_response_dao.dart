import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/LocationForm1Response/location_form1_response.dart';
part "location_form1_response_dao.g.dart";

@UseDao(tables: [LocationForm1ResponseModels])
class LocationForm1ResponseDao extends DatabaseAccessor<AppDatabase> with _$LocationForm1ResponseDaoMixin {
  final AppDatabase db;

  LocationForm1ResponseDao(this.db) : super(db);

  Future<List<LocationForm1ResponseModel>> getAllLocationForm1Response() => select(locationForm1ResponseModels).get();
  Stream<List<LocationForm1ResponseModel>> watchAllLocationForm1Response() => select(locationForm1ResponseModels).watch();
  Future insertLocationForm1Response(LocationForm1ResponseModel locationForm1ResponseModel) => into(locationForm1ResponseModels).insert(locationForm1ResponseModel, mode: InsertMode.insertOrReplace);
  Future updateLocationForm1Response(LocationForm1ResponseModel locationForm1ResponseModel) => update(locationForm1ResponseModels).replace(locationForm1ResponseModel);
  Future deleteLocationForm1Response(LocationForm1ResponseModel locationForm1ResponseModel) => delete(locationForm1ResponseModels).delete(locationForm1ResponseModel);

  Future deleteAll(){
    return (delete(locationForm1ResponseModels).go());
  }

  Future<List<LocationForm1ResponseModel>> getSelectedForm1Response(String id, String userId){
    return (select(locationForm1ResponseModels)
      ..where((t) => t.locationId.equals(id))
      ..where((t) => t.userId.equals(userId))
    ).get();
  }

}