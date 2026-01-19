import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/analyser_survey_details_hive_model.dart';

class AnalyserSurveyDetailsHiveDao{
  final analyserSurveyBox = Boxes.getAnalyserSurveyDetails();

  List<AnalyserSurveyDetailsHiveModel> getSelectedSurveyDetail(String id){
    List<AnalyserSurveyDetailsHiveModel> list = [];
    for (var model in analyserSurveyBox.values) {
      if (model.lId == id ) {
        list.add(model);
      }
    }
    return list;

  }

}