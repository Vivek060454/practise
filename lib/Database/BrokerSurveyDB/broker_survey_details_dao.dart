import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/BrokerSurveyDB/broker_survey_details.dart';
part "broker_survey_details_dao.g.dart";

@UseDao(tables: [BrokerSurveyModels])
class BrokerSurveyDao extends DatabaseAccessor<AppDatabase> with _$BrokerSurveyDaoMixin {
  final AppDatabase db;

  BrokerSurveyDao(this.db) : super(db);

  Future<List<BrokerSurveyModel>> getAllSurveyDetails() => select(brokerSurveyModels).get();
  Stream<List<BrokerSurveyModel>> watchAllSurveyDetails() => select(brokerSurveyModels).watch();
  Future insertSurveyDetails(BrokerSurveyModel brokerSurveyModel) => into(brokerSurveyModels).insert(brokerSurveyModel, mode: InsertMode.insertOrReplace);
  Future updateSurveyDetails(BrokerSurveyModel brokerSurveyModel) => update(brokerSurveyModels).replace(brokerSurveyModel);
  Future deleteSurveyDetails(BrokerSurveyModel brokerSurveyModel) => delete(brokerSurveyModels).delete(brokerSurveyModel);

  Future deleteAll(){
    return (delete(brokerSurveyModels).go());
  }

  Future<List<BrokerSurveyModel>> getSelectedSurveyDetail(String id){
    return (select(brokerSurveyModels)
      ..where((t) => t.lId.equals(id))
    ).get();
  }

}