import 'package:moor_flutter/moor_flutter.dart';

class AnalyserSurveyModels extends Table{

  TextColumn get lsaId => text()();
  TextColumn get lId => text()();
  TextColumn get aqId => text()();
  TextColumn get lsaAnswer => text()();
  TextColumn get lsaAnswerWithMarks => text()();
  TextColumn get lsaScore => text()();
  TextColumn get lsaBy => text()();
  TextColumn get lsaTime => text()();
  TextColumn get lsaRemark => text()();

  @override
  Set<Column> get primaryKey => {lId};
}