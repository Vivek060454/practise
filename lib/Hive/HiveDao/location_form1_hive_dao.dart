import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/location_form1_hive_model.dart';

class LocationForm1HiveDao{
  final locationForm1Box = Boxes.getForm1();
  List<LocationForm1HiveModel> getSelectedForm1Response(String id, String userId){
    List<LocationForm1HiveModel> list = [];
    for (var model in locationForm1Box.values) {
      if (model.locationId ==id && model.userId ==userId )  {

        list.add(model);
      }
    }
    return list;

  }


}