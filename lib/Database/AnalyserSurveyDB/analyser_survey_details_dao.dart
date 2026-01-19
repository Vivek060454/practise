import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AnalyserSurveyDB/analyser_survey_details.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
part "analyser_survey_details_dao.g.dart";

@UseDao(tables: [AnalyserSurveyModels])
class AnalyserSurveyDao extends DatabaseAccessor<AppDatabase> with _$AnalyserSurveyDaoMixin {
  final AppDatabase db;

  AnalyserSurveyDao(this.db) : super(db);

  Future<List<AnalyserSurveyModel>> getAllSurveyDetails() => select(analyserSurveyModels).get();
  Stream<List<AnalyserSurveyModel>> watchAllSurveyDetails() => select(analyserSurveyModels).watch();
  Future insertSurveyDetails(AnalyserSurveyModel analyserSurveyModel) => into(analyserSurveyModels).insert(analyserSurveyModel , mode: InsertMode.insertOrReplace);
  Future updateSurveyDetails(AnalyserSurveyModel analyserSurveyModel) => update(analyserSurveyModels).replace(analyserSurveyModel);
  Future deleteSurveyDetails(AnalyserSurveyModel analyserSurveyModel) => delete(analyserSurveyModels).delete(analyserSurveyModel);

  Future deleteAll(){
    return (delete(analyserSurveyModels).go());
  }

  Future<List<AnalyserSurveyModel>> getSelectedSurveyDetail(String id){
    return (select(analyserSurveyModels)
      ..where((t) => t.lId.equals(id))
    ).get();
  }


}