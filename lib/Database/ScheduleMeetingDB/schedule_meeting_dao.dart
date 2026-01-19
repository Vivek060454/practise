import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/ScheduleMeetingDB/schedule_meeting.dart';
part "schedule_meeting_dao.g.dart";

@UseDao(tables: [ScheduleMeetingModels])
class ScheduleMeetingDao extends DatabaseAccessor<AppDatabase> with _$ScheduleMeetingDaoMixin {
  final AppDatabase db;

  ScheduleMeetingDao(this.db) : super(db);

  Future<List<ScheduleMeetingModel>> getAllLocationDetails() => select(scheduleMeetingModels).get();
  Stream<List<ScheduleMeetingModel>> watchAllLocationDetails() => select(scheduleMeetingModels).watch();
  Future insertLocationDetails(ScheduleMeetingModel scheduleMeetingModel) => into(scheduleMeetingModels).insert(scheduleMeetingModel, mode: InsertMode.insertOrReplace);
  Future updateLocationDetails(ScheduleMeetingModel scheduleMeetingModel) => update(scheduleMeetingModels).replace(scheduleMeetingModel);
  Future deleteLocationDetails(ScheduleMeetingModel scheduleMeetingModel) => delete(scheduleMeetingModels).delete(scheduleMeetingModel);


  Future deleteAll(){
    return (delete(scheduleMeetingModels).go());
  }

  Future<List<ScheduleMeetingModel>> getDataPending(String smId, String userId) {
    return (select(scheduleMeetingModels)
      ..where((tbl) => tbl.lsId.equals(smId))
      ..where((tbl) => tbl.smStatus.equals("0"))
      ..where((tbl) => tbl.smTo.equals(userId))
    ).get();
  }

  Future<List<ScheduleMeetingModel>> getDataUpcoming(String smId, String userId) {
    return (select(scheduleMeetingModels)
      ..where((tbl) => tbl.lsId.equals(smId))
      ..where((tbl) => tbl.smStatus.equals("1"))
      ..where((tbl) => tbl.smTo.equals(userId))
    ).get();
  }

}