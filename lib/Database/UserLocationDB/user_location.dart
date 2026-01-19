import 'package:moor_flutter/moor_flutter.dart';

class UserLocationModels extends Table {
  // Automatically sets 'id' as the primary key when using autoIncrement
  IntColumn get id => integer().autoIncrement()();
  TextColumn get regionId => text()();
  TextColumn get regionName => text()();
  TextColumn get subRegionId => text()();
  TextColumn get subRegionName => text()();
  TextColumn get pinCode => text()();
  TextColumn get fromLocation => text()();
  TextColumn get toLocation => text()();
}
