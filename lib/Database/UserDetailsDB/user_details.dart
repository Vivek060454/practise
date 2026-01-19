import 'package:moor_flutter/moor_flutter.dart';

class UserDetailsModels extends Table{
  TextColumn get uId => text().nullable()();
  TextColumn get uName => text().nullable()();
  TextColumn get uEmail => text().nullable()();
  TextColumn get uType => text().nullable()();
  TextColumn get uMobileNo => text().nullable()();


  @override
  Set<Column> get primaryKey => {uId};
}