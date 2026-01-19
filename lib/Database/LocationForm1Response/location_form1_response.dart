import 'package:moor_flutter/moor_flutter.dart';

class LocationForm1ResponseModels extends Table{

  TextColumn get id => text().nullable()();
  TextColumn get locationId => text().nullable()();
  TextColumn get form1QuestionId => text().nullable()();
  TextColumn get responseJson => text().nullable()();
  TextColumn get locationDetailId => text().nullable()();
  TextColumn get userId => text().nullable()();
  TextColumn get createdAt => text().nullable()();


  @override
  Set<Column> get primaryKey => {id};
}