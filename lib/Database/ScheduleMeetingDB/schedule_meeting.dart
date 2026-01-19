import 'package:moor_flutter/moor_flutter.dart';

class ScheduleMeetingModels extends Table{

  TextColumn get smId => text().nullable()();
  TextColumn get lsId => text().nullable()();
  TextColumn get smBy => text().nullable()();
  TextColumn get lId => text().nullable()();
  TextColumn get smTo => text().nullable()();
  TextColumn get smTime => text().nullable()();
  TextColumn get smDate => text().nullable()();
  TextColumn get smStatus => text().nullable()();

  @override
  Set<Column> get primaryKey => {lId};
}