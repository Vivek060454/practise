import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/user_location_hive_model.dart';

class UserLocationHiveDao{
  final userLocationBox = Boxes.getUserLocation();

  List<UserLocationHiveModel> getAllLocationsRegionWise(String region, String subRegion){
    List<UserLocationHiveModel> list = [];
    for (var model in userLocationBox.values) {
      if (model.rName ==region && model.srName == subRegion ) {
        list.add(model);
      }
    }
    return list;

  }


  List<UserLocationHiveModel> getAllLocations(){
    List<UserLocationHiveModel> list = [];
    for (var model in userLocationBox.values) {
      list.add(model);
    }
    return list;

  }

}