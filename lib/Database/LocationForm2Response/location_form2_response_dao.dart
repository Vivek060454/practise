import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/LocationForm2Response/location_form2_response.dart';
part "location_form2_response_dao.g.dart";

@UseDao(tables: [LocationForm2ResponseModels])
class LocationForm2ResponseDao extends DatabaseAccessor<AppDatabase> with _$LocationForm2ResponseDaoMixin {
  final AppDatabase db;
  LocationForm2ResponseDao(this.db) : super(db);

  Future<List<LocationForm2ResponseModel>> getAllLocationForm2Response() => select(locationForm2ResponseModels).get();
  Stream<List<LocationForm2ResponseModel>> watchAllLocationForm2Response() => select(locationForm2ResponseModels).watch();
  Future insertLocationForm2Response(LocationForm2ResponseModel locationForm2ResponseModel) => into(locationForm2ResponseModels).insert(locationForm2ResponseModel, mode: InsertMode.insertOrReplace);
  Future updateLocationForm2Response(LocationForm2ResponseModel locationForm2ResponseModel) => update(locationForm2ResponseModels).replace(locationForm2ResponseModel);
  Future deleteLocationForm2Response(LocationForm2ResponseModel locationForm2ResponseModel) => delete(locationForm2ResponseModels).delete(locationForm2ResponseModel);


  Future deleteAll(){
    return (delete(locationForm2ResponseModels).go());
  }

  Future<List<LocationForm2ResponseModel>> getSelectedForm2Response(String id, String userId){
    return (select(locationForm2ResponseModels)
      ..where((t) => t.locationId.equals(id))
      ..where((t) => t.userId.equals(userId))
    ).get();
  }

}