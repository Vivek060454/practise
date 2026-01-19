import 'package:moor_flutter/moor_flutter.dart';

class LocationForm2ResponseModels extends Table{

  TextColumn get id => text().nullable()();
  TextColumn get locationId => text().nullable()();
  TextColumn get sAnalysisJson => text().nullable()();
  TextColumn get wAnalysisJson => text().nullable()();
  TextColumn get oAnalysisJson => text().nullable()();
  TextColumn get tAnalysisJson => text().nullable()();
  TextColumn get rAnalysisJson => text().nullable()();
  TextColumn get userId => text().nullable()();
  TextColumn get createdAt => text().nullable()();


  @override
  Set<Column> get primaryKey => {locationId};
}