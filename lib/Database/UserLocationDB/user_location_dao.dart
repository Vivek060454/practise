import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/UserLocationDB/user_location.dart';
part "user_location_dao.g.dart";

@UseDao(tables: [UserLocationModels])
class UserLocationsDao extends DatabaseAccessor<AppDatabase> with _$UserLocationsDaoMixin {
  final AppDatabase db;

  UserLocationsDao(this.db) : super(db);

  Future<List<UserLocationModel>> getAllLocations() => select(userLocationModels).get();
  Stream<List<UserLocationModel>> watchAllLocations() => select(userLocationModels).watch();
  Future insertLocation(UserLocationModel userLocationModel) => into(userLocationModels).insert(userLocationModel, mode: InsertMode.insertOrReplace);
  Future updateLocation(UserLocationModel userLocationModel) => update(userLocationModels).replace(userLocationModel);
  Future deleteLocation(UserLocationModel userLocationModel) => delete(userLocationModels).delete(userLocationModel);

  Future deleteAll(){
    return (delete(userLocationModels).go());
  }

  Future<List<UserLocationModel>> getAllLocationsRegionWise(String region, String subRegion){
    return(select(userLocationModels)
        ..where((tbl) => tbl.regionName.equals(region))
        ..where((tbl) => tbl.subRegionName.equals(subRegion))
    ).get();
  }

}