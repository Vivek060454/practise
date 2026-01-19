import 'package:moor_flutter/moor_flutter.dart';

class LocationDetailModels extends Table{

  TextColumn get ldId => text().nullable()();
  TextColumn get lId => text().nullable()();
  TextColumn get lAddr1 => text().nullable()();
  TextColumn get lAddr2 => text().nullable()();
  TextColumn get lLandmark => text().nullable()();
  TextColumn get lSubcity => text().nullable()();
  TextColumn get lCity => text().nullable()();
  TextColumn get lPincode => text().nullable()();
  TextColumn get lLat => text().nullable()();
  TextColumn get lLong => text().nullable()();
  TextColumn get lOtherDetails => text().nullable()();
  TextColumn get lPhoto => text().nullable()();
  TextColumn get lVideo => text().nullable()();
  TextColumn get lPercentage => text().nullable()();
  TextColumn get lPercentageAnalyser => text().nullable()();
  TextColumn get bRating1 => text().nullable()();
  TextColumn get bRating2 => text().nullable()();
  TextColumn get bRating3 => text().nullable()();
  TextColumn get bRating4 => text().nullable()();
  TextColumn get bRating5 => text().nullable()();
  TextColumn get bRating6 => text().nullable()();
  TextColumn get aRatingFrB => text().nullable()();
  TextColumn get aRatingFrL => text().nullable()();
  TextColumn get lFloorPlan => text().nullable()();
  TextColumn get lifeCycleFirstCut => text().nullable()();
  TextColumn get heatMapFile => text().nullable()();
  TextColumn get lifeCycleFinalCut => text().nullable()();
  TextColumn get analyserRating => text().nullable()();
  TextColumn get analyserVideo => text().nullable()();
  TextColumn get locationRating => text().nullable()();
  TextColumn get lifeCycleFinalCutBy => text().nullable()();
  TextColumn get lifeCycleFinalCutTime => text().nullable()();
  TextColumn get analyserRatingBy => text().nullable()();
  TextColumn get analyserRatingTime => text().nullable()();
  TextColumn get locationRatingBy => text().nullable()();
  TextColumn get locationRatingTime => text().nullable()();
  TextColumn get heatMapUpdatedBy => text().nullable()();
  TextColumn get heatMapUpdatedTime => text().nullable()();

  @override
  Set<Column> get primaryKey => {lId};
}