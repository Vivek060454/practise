import '../HiveBoxes/boxes.dart';
import '../hiveModel/location_form2_hive_model.dart';

class LocationForm2HiveDao{
  final locationForm2Box = Boxes.getLocationForm2();
  List<LocationForm2HiveModel> getSelectedForm2Response(String id, String userId){
    List<LocationForm2HiveModel> list = [];
    for (var model in locationForm2Box.values) {
      if(model.locationId == id && model.userId == userId){
        list.add(model);
      }
    }

    return list;
  }


}