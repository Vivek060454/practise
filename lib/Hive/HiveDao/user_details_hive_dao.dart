import 'package:wellness1/Hive/HiveBoxes/boxes.dart';

import '../hiveModel/user_details_hive_model.dart';

class UserDetailsHiveDao{
  final userDetailsBox = Boxes.getDetails();

  List<UserDetailsHiveModel> getAllUserDetails(){
    List<UserDetailsHiveModel> list = [];
    for (var model in userDetailsBox.values) {
      list.add(model);
    }
    return list;
  }


  List<UserDetailsHiveModel> getUserDetailsById(String id){
    List<UserDetailsHiveModel> list = [];
    for (var model in userDetailsBox.values) {
      if(model.uId == id) list.add(model);
    }
    return list;
  }

  List<UserDetailsHiveModel> getAllSelectedUserDetails(){
    List<UserDetailsHiveModel> list = [];
    for (var model in userDetailsBox.values) {
      if(model.uType == "4" || model.uType == "5") list.add(model);
    }
    return list;
  }
}