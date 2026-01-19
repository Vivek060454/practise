import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/broker_survey_details_hive_model.dart';

class BrokerSurveyDetailsHiveDao{
  final brokerSurveyBox = Boxes.getBrokerSurveyDetails();

  List<BrokerSurveyDetailsHiveModel> getSelectedSurveyDetail(String id){
    List<BrokerSurveyDetailsHiveModel> list = [];
    brokerSurveyBox.values.forEach((BrokerSurveyDetailsHiveModel model) {
      if (model.lId ==id ) {
        list.add(model);
      }
    });
    return list;
  }

}