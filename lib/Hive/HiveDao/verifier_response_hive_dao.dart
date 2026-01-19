import 'package:wellness1/Hive/HiveBoxes/boxes.dart';

import '../hiveModel/verifier_response_hive_model.dart';

class VerifierResponseHiveDao{
  final verifierResponseBox = Boxes.getVerifierResponse();

  List<VerifierResponseHiveModel> getAllVerifierResponse(){
    List<VerifierResponseHiveModel> list = [];
    for (var model in verifierResponseBox.values) {
      list.add(model);
    }
    return list;
  }

  List<VerifierResponseHiveModel> getVerifierResponse(String id){
    List<VerifierResponseHiveModel> list = [];
    for (var model in verifierResponseBox.values) {
      if(model.lId == id) list.add(model);
    }
    return list;
  }
}