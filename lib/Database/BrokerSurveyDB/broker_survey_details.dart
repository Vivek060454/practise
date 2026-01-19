import 'package:moor_flutter/moor_flutter.dart';

class BrokerSurveyModels extends Table{

  TextColumn get lsbId => text()();
  TextColumn get lId => text()();
  TextColumn get bqId => text()();
  TextColumn get lsbAnswer => text()();
  TextColumn get lsbAnswerWithMarks => text()();
  TextColumn get lsbScore => text()();
  TextColumn get lsbBy => text()();
  TextColumn get lsbTime => text()();

  @override
  Set<Column> get primaryKey => {lId};
}