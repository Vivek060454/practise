import 'package:moor_flutter/moor_flutter.dart';

class LocationStatusModels extends Table{

  TextColumn get lId => text().nullable()();
  TextColumn get lCode => text().nullable()();
  TextColumn get lName => text().nullable()();
  TextColumn get lLocBroker => text().nullable()();
  TextColumn get lCreatedBy => text().nullable()();
  TextColumn get lCreatedTime => text().nullable()();
  TextColumn get lStage => text().nullable()();
  TextColumn get lsId => text().nullable()();
  TextColumn get lAnalyser => text().nullable()();
  TextColumn get lVerifier => text().nullable()();
  TextColumn get lApprover => text().nullable()();
  TextColumn get lClose => text().nullable()();
  TextColumn get lCloseBy => text().nullable()();
  TextColumn get lCloseTime => text().nullable()();
  TextColumn get rId => text().nullable()();
  TextColumn get srId => text().nullable()();
  TextColumn get lStage2LsId => text().nullable()();
  TextColumn get lStage2Invitees => text().nullable()();
  TextColumn get lStage2MeetingTime => text().nullable()();
  TextColumn get lStage6LsId => text().nullable()();
  TextColumn get lStage6Invitees => text().nullable()();
  TextColumn get lStage6MeetingTime => text().nullable()();
  TextColumn get lReschedule => text().nullable()();
  TextColumn get lRescheduleTime => text().nullable()();
  TextColumn get lModifiedBy => text().nullable()();
  TextColumn get lModifiedTime => text().nullable()();
  TextColumn get lHotColdMaybe => text().nullable()();
  TextColumn get lHotReason => text().nullable()();
  TextColumn get lHotScore => text().nullable()();
  TextColumn get lColdReason => text().nullable().withLength(max: 200)();
  TextColumn get lColdScore => text().nullable()();
  TextColumn get lMaybeReason => text().nullable()();
  TextColumn get lMaybeScore => text().nullable()();
  TextColumn get documentPresent => text().nullable()();
  TextColumn get active => text().nullable()();
  TextColumn get inactivatedBy => text().nullable()();
  TextColumn get inactivatedTime => text().nullable()();
  TextColumn get lStage13LsId => text().nullable()();
  TextColumn get lStage13Invitees => text().nullable()();
  TextColumn get lStage13MeetingTime => text().nullable()();
  TextColumn get lNameChangeFlag => text().nullable()();
  TextColumn get remark => text().nullable()();
  TextColumn get remarkAV => text().nullable()();

  @override
  Set<Column> get primaryKey => {lId};
}