import 'package:moor_flutter/moor_flutter.dart';

class VerifierResponseModels extends Table{

  TextColumn get paybackMonth => text().nullable()();
  TextColumn get margin => text().nullable()();
  TextColumn get noOfStaff => text().nullable()();
  TextColumn get capex => text().nullable()();
  TextColumn get businessProjection1 => text().nullable()();
  TextColumn get businessProjection6 => text().nullable()();
  TextColumn get businessProjection12 => text().nullable()();
  TextColumn get businessProjection60 => text().nullable()();
  TextColumn get ratingBrandCommunication => text().nullable()();
  TextColumn get ratingBusinessPotential => text().nullable()();
  TextColumn get comments => text().nullable()();
  TextColumn get lId => text().nullable()();
  TextColumn get createdAt => text().nullable()();
  TextColumn get createdBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {lId};
}